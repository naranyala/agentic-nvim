const std = @import("std");

const GrepOptions = struct {
    ignore_case: bool = false,
    whole_word: bool = false,
    line_number: bool = true,
    count_only: bool = false,
    files_with_matches: bool = false,
    max_count: usize = std.math.maxInt(usize),
};

pub fn main() !void {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    const args = try std.process.argsAlloc(allocator);
    defer std.process.argsFree(allocator, args);

    var pattern: []const u8 = "";
    var path: []const u8 = ".";
    var opts = GrepOptions{};

    var i: usize = 1;
    while (i < args.len) : (i += 1) {
        if (std.mem.eql(u8, args[i], "-i")) {
            opts.ignore_case = true;
        } else if (std.mem.eql(u8, args[i], "-w")) {
            opts.whole_word = true;
        } else if (std.mem.eql(u8, args[i], "-n")) {
            opts.line_number = true;
        } else if (std.mem.eql(u8, args[i], "-c")) {
            opts.count_only = true;
        } else if (std.mem.eql(u8, args[i], "-l")) {
            opts.files_with_matches = true;
        } else if (std.mem.eql(u8, args[i], "-m")) {
            if (i + 1 < args.len) {
                opts.max_count = try std.fmt.parseInt(usize, args[i + 1], 10);
                i += 1;
            }
        } else if (args[i][0] != '-') {
            if (pattern.len == 0) {
                pattern = args[i];
            } else {
                path = args[i];
            }
        }
    }

    if (pattern.len == 0) {
        try std.io.getStdErr().writeAll("Usage: nvim-grep [-i] [-w] [-n] [-c] [-l] [-m max] pattern [path]\n");
        return error.InvalidArguments;
    }

    var search_pattern = pattern;
    var folded_pattern: [256]u8 = undefined;
    if (opts.ignore_case) {
        folded_pattern = std.ascii.toLower(folded_pattern[0..pattern.len].*);
        search_pattern = &folded_pattern;
    }

    var searcher = GrepSearcher{
        .allocator = allocator,
        .pattern = search_pattern,
        .opts = opts,
    };

    try searcher.search(path);
}

const GrepSearcher = struct {
    allocator: std.mem.Allocator,
    pattern: []const u8,
    opts: GrepOptions,

    fn search(self: *GrepSearcher, path: []const u8) !void {
        const stat = try std.fs.cwd().statFile(path);
        if (stat.kind == .file) {
            try self.searchFile(path);
        } else if (stat.kind == .directory) {
            var dir = try std.fs.cwd().openDir(path, .{ .iterate = true });
            defer dir.close();
            var walker = try dir.walk(self.allocator);
            defer walker.deinit();

            while (try walker.next()) |entry| {
                if (entry.kind == .file) {
                    if (!self.shouldIgnore(entry.path)) {
                        try self.searchFile(entry.path);
                    }
                }
            }
        }
    }

    fn shouldIgnore(self: *GrepSearcher, path: []const u8) bool {
        _ = self;
        const ignored = &[_][]const u8{ "node_modules", ".git", "dist", "build", "target", "__pycache__" };
        for (ignored) |ign| {
            if (std.mem.containsAtLeast(u8, path, ign.len) and std.mem.indexOf(u8, path, ign) != null) {
                return true;
            }
        }
        return false;
    }

    fn searchFile(self: *GrepSearcher, filepath: []const u8) !void {
        const file = try std.fs.cwd().openFile(filepath, .{});
        defer file.close();

        var buf_reader = std.io.bufferedReader(file.reader());
        var reader = buf_reader.reader();

        var line_num: usize = 1;
        var match_count: usize = 0;
        var buf: [4096]u8 = undefined;

        while (true) {
            const n = reader.read(&buf) catch { break; };
            if (n == 0) break;

            var line_end: usize = 0;
            while (line_end < n and buf[line_end] != '\n') : (line_end += 1) {}

            const line = buf[0..line_end];

            if (self.matchLine(line)) {
                match_count += 1;
                if (self.opts.count_only) continue;
                if (match_count > self.opts.max_count) break;

                if (self.opts.files_with_matches) {
                    try std.io.getStdOut().writeAll(filepath);
                    try std.io.getStdOut().writeAll("\n");
                    return;
                }

                if (self.opts.line_number) {
                    try std.io.getStdOut().print("{s}:{d}:{s}\n", .{ filepath, line_num, line });
                } else {
                    try std.io.getStdOut().print("{s}\n", .{line});
                }
            }

            line_num += 1;
        }

        if (self.opts.count_only and match_count > 0) {
            try std.io.getStdOut().print("{s}:{d}\n", .{ filepath, match_count });
        }
    }

    fn matchLine(self: *GrepSearcher, line: []const u8) bool {
        if (self.opts.whole_word) {
            var search_buf: [256]u8 = undefined;
            const search_line = if (self.opts.ignore_case) {
                const len = std.ascii.lowerString(&search_buf, line);
                search_buf[0..len];
            } else line;

            var pos: usize = 0;
            while (pos < search_line.len) {
                const idx = std.mem.indexOf(u8, search_line[pos..], self.pattern) orelse break;
                const start = pos + idx;
                const end = start + self.pattern.len;

                const before_ok = start == 0 or !std.ascii.isAlnum(search_line[start - 1]);
                const after_ok = end >= search_line.len or !std.ascii.isAlnum(search_line[end]);

                if (before_ok and after_ok) return true;
                pos = end;
            }
            return false;
        } else if (self.opts.ignore_case) {
            var search_buf: [4096]u8 = undefined;
            const len = std.ascii.lowerString(&search_buf, line);
            return std.mem.indexOf(u8, search_buf[0..len], self.pattern) != null;
        } else {
            return std.mem.indexOf(u8, line, self.pattern) != null;
        }
    }
};
