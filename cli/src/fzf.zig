const std = @import("std");
const builtin = @import("builtin");

const FzfState = struct {
    items: std.ArrayList([]const u8),
    selected: usize = 0,
    query: []const u8 = "",
    results: std.ArrayList(usize),
    scroll: usize = 0,
};

const ANSI = struct {
    const clear = "\x1b[2J";
    const clear_line = "\x1b[2K";
    const hide_cursor = "\x1b[?25l";
    const show_cursor = "\x1b[?25h";
    const reset = "\x1b[0m";
    const bold = "\x1b[1m";
    const dim = "\x1b[2m";
    const yellow = "\x1b[33m";
    const magenta = "\x1b[35m";
    const cyan = "\x1b[36m";
    const gray = "\x1b[90m";
    const green = "\x1b[32m";

    fn moveCursor(x: usize, y: usize) []const u8 {
        return std.fmt.comptimePrint("\x1b[{};{}H", .{ y + 1, x + 1 });
    }

    fn cursorUp(n: usize) []const u8 {
        return std.fmt.comptimePrint("\x1b[{}A", .{n});
    }

    fn cursorDown(n: usize) []const u8 {
        return std.fmt.comptimePrint("\x1b[{}B", .{n});
    }
};

const FZF = struct {
    allocator: std.mem.Allocator,
    items: std.ArrayList([]const u8),
    query: std.ArrayList(u8),
    selected: usize = 0,
    scroll: usize = 0,
    result_indices: std.ArrayList(usize),
    window_height: usize = 20,

    fn init(alloc: std.mem.Allocator) FZF {
        return .{
            .allocator = alloc,
            .items = std.ArrayList([]const u8).init(alloc),
            .query = std.ArrayList(u8).init(alloc),
            .result_indices = std.ArrayList(usize).init(alloc),
        };
    }

    fn deinit(self: *FZF) void {
        for (self.items.items) |item| self.allocator.free(item);
        self.items.deinit();
        self.query.deinit();
        self.result_indices.deinit();
    }

    fn readInput(self: *FZF) !void {
        const stdin = std.io.getStdIn();
        const file = stdin.handle;

        while (true) {
            var buf: [8]u8 = undefined;
            const n = std.os.read(file, &buf) catch return;
            if (n == 0) return;

            const byte = buf[0];

            if (byte == 27) {
                if (n >= 3 and buf[1] == '[') {
                    switch (buf[2]) {
                        'A' => self.moveUp(),
                        'B' => self.moveDown(),
                        '7' => self.moveHome(),
                        '8' => self.moveEnd(),
                        else => {},
                    }
                } else {
                    return;
                }
            } else if (byte == 127 or byte == 8) {
                self.deleteChar();
            } else if (byte == 13 or byte == 10) {
                return;
            } else if (byte >= 32) {
                try self.query.append(buf[0]);
                try self.filter();
            }

            self.render();
        }
    }

    fn moveUp(self: *FZF) void {
        if (self.selected > 0) {
            self.selected -= 1;
            if (self.selected < self.scroll) {
                self.scroll = self.selected;
            }
        }
    }

    fn moveDown(self: *FZF) void {
        if (self.selected < self.result_indices.items.len - 1) {
            self.selected += 1;
            if (self.selected >= self.scroll + self.window_height) {
                self.scroll = self.selected - self.window_height + 1;
            }
        }
    }

    fn moveHome(self: *FZF) void {
        self.selected = 0;
        self.scroll = 0;
    }

    fn moveEnd(self: *FZF) void {
        self.selected = self.result_indices.items.len - 1;
        if (self.selected >= self.window_height) {
            self.scroll = self.selected - self.window_height + 1;
        }
    }

    fn deleteChar(self: *FZF) void {
        if (self.query.items.len > 0) {
            _ = self.query.pop();
            self.filter() catch {};
        }
    }

    fn filter(self: *FZF) !void {
        self.result_indices.clearRetainingCapacity();

        if (self.query.items.len == 0) {
            for (self.items.items, 0..) |_, i| {
                try self.result_indices.append(i);
            }
            return;
        }

        for (self.items.items, 0..) |item, i| {
            if (fuzzyMatch(self.query.items, item)) {
                try self.result_indices.append(i);
            }
        }

        if (self.result_indices.items.len > 0) {
            self.selected = 0;
            self.scroll = 0;
        }
    }

    fn fuzzyMatch(query: []const u8, target: []const u8) bool {
        var qidx: usize = 0;
        for (target) |c| {
            if (qidx >= query.len) break;
            if (std.ascii.toLower(c) == std.ascii.toLower(query[qidx])) {
                qidx += 1;
            }
        }
        return qidx == query.len;
    }

    fn render(self: *FZF) void {
        const stdout = std.io.getStdOut();

        stdout.writeAll(ANSI.hide_cursor) catch return;
        stdout.writeAll(ANSI.moveCursor(0, 0)) catch return;
        stdout.writeAll(ANSI.clear_line) catch return;

        stdout.writeAll(ANSI.yellow) catch return;
        stdout.writeAll("> ") catch return;
        stdout.writeAll(ANSI.reset) catch return;

        stdout.writeAll(self.query.items) catch return;
        stdout.writeAll(ANSI.clear_line) catch return;
        stdout.writeAll("\n") catch return;

        const num_results = self.result_indices.items.len;
        const start = self.scroll;
        const end = @min(start + self.window_height, num_results);

        for (start..end) |i| {
            const idx = self.result_indices.items[i];
            const item = self.items.items[idx];

            if (i == self.selected) {
                stdout.writeAll(ANSI.green) catch return;
                stdout.writeAll("> ") catch return;
                stdout.writeAll(item) catch return;
                stdout.writeAll(ANSI.reset) catch return;
            } else {
                stdout.writeAll("  ") catch return;
                stdout.writeAll(item) catch return;
            }
            stdout.writeAll(ANSI.clear_line) catch return;
            stdout.writeAll("\n") catch return;
        }

        stdout.writeAll(ANSI.clear_line) catch return;
        stdout.writeAll(ANSI.dim) catch return;
        std.fmt.format(stdout, "{d}/{d}", .{ num_results, self.items.items.len }) catch {};
        stdout.writeAll(ANSI.reset) catch {};

        stdout.writeAll(ANSI.show_cursor) catch {};
    }

    fn run(self: *FZF) !void {
        try self.filter();

        const stdout = std.io.getStdOut();
        try stdout.writeAll(ANSI.clear);
        try stdout.writeAll(ANSI.hide_cursor);

        self.render();
        self.readInput() catch {};

        try stdout.writeAll(ANSI.show_cursor);
        try stdout.writeAll(ANSI.moveCursor(0, @intCast(self.window_height + 2)));

        if (self.result_indices.items.len > 0) {
            const selected_idx = self.result_indices.items[self.selected];
            try stdout.writeAll(self.items.items[selected_idx]);
        }
    }
};

pub fn main() !void {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var fzf = FZF.init(allocator);
    defer fzf.deinit();

    const stdin = std.io.getStdIn();
    var reader = stdin.reader();

    var buf: [4096]u8 = undefined;
    while (true) {
        const n = reader.read(&buf) catch break;
        if (n == 0) break;

        const line = try allocator.dupe(u8, buf[0..n]);
        const trimmed = std.mem.trimRight(u8, line, "\r\n");
        if (trimmed.len > 0) {
            try fzf.items.append(trimmed);
        }
    }

    if (builtin.os == .linux) {
        try enableRawMode();
    }

    try fzf.run();

    if (builtin.os == .linux) {
        try disableRawMode();
    }
}

fn enableRawMode() !void {
    const termios = try std.os.tcgetattr(std.io.getStdIn().handle);
    var raw = termios;
    raw.lflag &= ~(std.os.lflag.ICANON | std.os.lflag.ECHO);
    try std.os.tcsetattr(std.io.getStdIn().handle, .NOW, raw);
}

fn disableRawMode() void {
    const termios = std.os.tcgetattr(std.io.getStdIn().handle) catch return;
    var raw = termios;
    raw.lflag |= std.os.lflag.ICANON | std.os.lflag.ECHO;
    std.os.tcsetattr(std.io.getStdIn().handle, .NOW, raw) catch {};
}
