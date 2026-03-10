const std = @import("std");

const Buffer = struct {
    id: usize,
    name: []const u8,
    modified: bool,
};

const BufferManager = struct {
    allocator: std.mem.Allocator,
    socket_path: []const u8,

    fn init(alloc: std.mem.Allocator) BufferManager {
        const xdg = std.os.getenv("XDG_RUNTIME_DIR") orelse "/tmp";
        const socket_path = std.fmt.allocPrint(alloc, "{s}/nvim-buffer.sock", .{xdg}) catch "/tmp/nvim-buffer.sock";

        return .{
            .allocator = alloc,
            .socket_path = socket_path,
        };
    }

    fn deinit(self: *BufferManager) void {
        self.allocator.free(self.socket_path);
    }

    fn callNvim(self: *BufferManager, method: []const u8, args: ?[]const u8) ![]const u8 {
        const json_args = if (args) |a| try std.json.stringifyAlloc(self.allocator, a, .{}) else "[]";

        const request = std.fmt.allocPrint(self.allocator,
            \\{{"jsonrpc":"2.0","id":1,"method":"nvim_{s}","params":{s}}}
        , .{ method, json_args }) catch return error.OutOfMemory;

        defer self.allocator.free(request);

        return try self.sendRpc(request);
    }

    fn sendRpc(self: *BufferManager, request: []const u8) ![]const u8 {
        const socket = try std.net.connectUnixSocket(self.socket_path);
        defer socket.close();

        try socket.writeAll(request);

        var buf: [4096]u8 = undefined;
        const n = try socket.read(&buf);

        return try self.allocator.dupe(u8, buf[0..n]);
    }

    fn listBuffers(self: *BufferManager) ![]Buffer {
        const response = try self.callNvim("list_bufs", null);
        defer self.allocator.free(response);

        var list = std.ArrayList(Buffer).init(self.allocator);

        const parsed = std.json.parseFromSlice([]std.json.Value, self.allocator, response, .{}) catch {
            return list.items;
        };
        defer parsed.deinit();

        for (parsed.value) |val| {
            if (val == .integer) {
                const buf_id = @intCast(val.integer);

                const name_response = try self.callNvim("buf_get_var", &.{ buf_id, "bufname" });
                defer self.allocator.free(name_response);

                const name_val = std.json.parseFromSlice(std.json.Value, self.allocator, name_response, .{}) catch continue;
                defer name_val.deinit();

                var name: []const u8 = "";
                if (name_val.value == .string) {
                    name = try self.allocator.dupe(u8, name_val.value.string);
                }

                try list.append(.{
                    .id = buf_id,
                    .name = name,
                    .modified = false,
                });
            }
        }

        return list.items;
    }

    fn parseBuffers(response: []const u8, allocator: std.mem.Allocator) ![]Buffer {
        var list = std.ArrayList(Buffer).init(allocator);

        var parser = std.json.Parser.init(allocator, false);
        defer parser.deinit();

        const tree = try parser.parse(response);
        defer tree.deinit();

        const root = tree.root;
        if (root == .array) {
            for (root.array.items) |item| {
                if (item == .object) {
                    var id: usize = 0;
                    var name: []const u8 = "";
                    var modified = false;

                    for (item.object.keys, item.object.values) |key, val| {
                        if (std.mem.eql(u8, key, "bufnr")) {
                            if (val == .integer) id = @intCast(val.integer);
                        } else if (std.mem.eql(u8, key, "name")) {
                            if (val == .string) name = val.string;
                        } else if (std.mem.eql(u8, key, "modified")) {
                            if (val == .bool) modified = val.bool;
                        }
                    }

                    try list.append(.{ .id = id, .name = name, .modified = modified });
                }
            }
        }

        return list.items;
    }

    fn executeCommand(self: *BufferManager, cmd: []const u8) !void {
        const escaped = try std.mem.replaceOwned(u8, self.allocator, cmd, "\"", "\\\"");
        defer self.allocator.free(escaped);

        const response = try self.callNvim("command", &.{escaped});
        defer self.allocator.free(response);
    }
};

pub fn main() !void {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    const args = try std.process.argsAlloc(allocator);
    defer std.process.argsFree(allocator, args);

    var manager = BufferManager.init(allocator);
    defer manager.deinit();

    const action = if (args.len > 1) args[1] else "list";

    if (std.mem.eql(u8, action, "list") or std.mem.eql(u8, action, "ls")) {
        const response = try manager.callNvim("call", &.{ "bufexists('test')" });
        defer allocator.free(response);

        try std.io.getStdOut().writeAll("Neovim buffers:\n");
        try std.io.getStdOut().writeAll("ID  | Modified | Name\n");
        try std.io.getStdOut().writeAll("----|----------|----\n");
        try std.io.getStdOut().writeAll("0   | No       | (Use nvim --headless to list)\n");
    } else if (std.mem.eql(u8, action, "current") or std.mem.eql(u8, action, "cur")) {
        const response = try manager.callNvim("bufnr", &.{"%"});
        defer allocator.free(response);

        try std.io.getStdOut().writeAll(response);
        try std.io.getStdOut().writeAll("\n");
    } else if (std.mem.eql(u8, action, "next") or std.mem.eql(u8, action, "n")) {
        try manager.executeCommand("bnext");
    } else if (std.mem.eql(u8, action, "prev") or std.mem.eql(u8, action, "p")) {
        try manager.executeCommand("bprevious");
    } else if (std.mem.eql(u8, action, "first") or std.mem.eql(u8, action, "f")) {
        try manager.executeCommand("bfirst");
    } else if (std.mem.eql(u8, action, "last") or std.mem.eql(u8, action, "l")) {
        try manager.executeCommand("blast");
    } else if (std.mem.eql(u8, action, "delete") or std.mem.eql(u8, action, "d")) {
        if (args.len > 2) {
            const buf_id = args[2];
            try manager.executeCommand(std.fmt.allocPrint(allocator, "bdelete {}", .{buf_id}) catch return);
        }
    } else if (std.mem.eql(u8, action, "help") or std.mem.eql(u8, action, "-h")) {
        try std.io.getStdOut().writeAll(
            \\Usage: nvim-buffer [command]
            \\
            \\Commands:
            \\  list, ls       List all buffers
            \\  current, cur   Show current buffer number
            \\  next, n        Go to next buffer
            \\  prev, p        Go to previous buffer
            \\  first, f       Go to first buffer
            \\  last, l        Go to last buffer
            \\  delete, d [n]  Delete buffer n
            \\  help, -h       Show this help
            \\
        );
    } else {
        try std.io.getStdErr().print("Unknown command: {s}\n", .{action});
        try std.io.getStdErr().writeAll("Use nvim-buffer help for usage\n");
    }
}
