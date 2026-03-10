const std = @import("std");
const mem = std.mem;
const json = std.json;
const fs = std.fs;

const Bookmark = struct {
    id: usize,
    filepath: []const u8,
    line: usize,
    description: []const u8,
    created_at: i64,

    fn jsonStringify(self: *const Bookmark, jws: anytype) !void {
        try jws.writeObject(&[_]std.json.Field{
            .{ .name = "id", .value = .{ .integer = @intCast(self.id) } },
            .{ .name = "filepath", .value = .{ .string = self.filepath } },
            .{ .name = "line", .value = .{ .integer = @intCast(self.line) } },
            .{ .name = "description", .value = .{ .string = self.description } },
            .{ .name = "created_at", .value = .{ .integer = self.created_at } },
        });
    }
};

const BookmarkStore = struct {
    allocator: std.mem.Allocator,
    bookmarks: std.ArrayList(Bookmark),
    next_id: usize,
    filepath: []const u8,

    fn init(allocator: std.mem.Allocator, filepath: []const u8) !BookmarkStore {
        var store = BookmarkStore{
            .allocator = allocator,
            .bookmarks = std.ArrayList(Bookmark).init(allocator),
            .next_id = 1,
            .filepath = try allocator.dupe(u8, filepath),
        };
        try store.load();
        return store;
    }

    fn deinit(self: *BookmarkStore) void {
        for (self.bookmarks.items) |*b| {
            self.allocator.free(b.filepath);
            self.allocator.free(b.description);
        }
        self.bookmarks.deinit();
        self.allocator.free(self.filepath);
    }

    fn load(self: *BookmarkStore) !void {
        const file = fs.cwd().openFile(self.filepath, .{}) catch return;
        defer file.close();

        const content = file.readToEndAlloc(self.allocator, std.math.maxInt(usize)) catch return;
        defer self.allocator.free(content);

        if (content.len == 0) return;

        var parser = json.Parser.init(self.allocator, false);
        defer parser.deinit();

        const tree = parser.parse(content) catch return;
        defer tree.deinit();

        const root = tree.root;
        if (root != .object) return;

        const bookmarks_array = root.object.get("bookmarks") orelse return;
        if (bookmarks_array != .array) return;

        const next_id_val = root.object.get("next_id") orelse return;
        if (next_id_val == .integer) {
            self.next_id = @intCast(next_id_val.integer + 1);
        }

        for (bookmarks_array.array.items) |item| {
            if (item != .object) continue;

            const filepath = item.object.get("filepath") orelse continue;
            const line = item.object.get("line") orelse continue;
            const description = item.object.get("description") orelse continue;
            const created_at = item.object.get("created_at") orelse continue;
            const id = item.object.get("id") orelse continue;

            if (filepath != .string or line != .integer or description != .string or created_at != .integer or id != .integer) continue;

            const bookmark = Bookmark{
                .id = @intCast(id.integer),
                .filepath = try self.allocator.dupe(u8, filepath.string),
                .line = @intCast(line.integer),
                .description = try self.allocator.dupe(u8, description.string),
                .created_at = created_at.integer,
            };
            try self.bookmarks.append(bookmark);
        }
    }

    fn save(self: *const BookmarkStore) !void {
        var file = try fs.cwd().createFile(self.filepath, .{});
        defer file.close();

        var writer = file.writer();

        try writer.writeAll("{\n  \"bookmarks\": [\n");

        for (self.bookmarks.items, 0..) |b, i| {
            try writer.writeAll("    {\n");
            try writer.print("      \"id\": {},\n", .{b.id});
            try writer.print("      \"filepath\": \"{}\",\n", .{std.json.escapeString(b.filepath)});
            try writer.print("      \"line\": {},\n", .{b.line});
            try writer.print("      \"description\": \"{}\",\n", .{std.json.escapeString(b.description)});
            try writer.print("      \"created_at\": {}\n", .{b.created_at});
            try writer.writeAll("    }");
            if (i < self.bookmarks.items.len - 1) try writer.writeAll(",");
            try writer.writeAll("\n");
        }

        try writer.writeAll("  ],\n");
        try writer.print("  \"next_id\": {}\n", .{self.next_id});
        try writer.writeAll("}\n");
    }

    fn add(self: *BookmarkStore, filepath: []const u8, line: usize, description: []const u8) !usize {
        const bookmark = Bookmark{
            .id = self.next_id,
            .filepath = try self.allocator.dupe(u8, filepath),
            .line = line,
            .description = try self.allocator.dupe(u8, description),
            .created_at = std.time.timestamp(),
        };
        try self.bookmarks.append(bookmark);
        const id = self.next_id;
        self.next_id += 1;
        try self.save();
        return id;
    }

    fn remove(self: *BookmarkStore, id: usize) !bool {
        for (self.bookmarks.items, 0..) |b, i| {
            if (b.id == id) {
                self.allocator.free(self.bookmarks.items[i].filepath);
                self.allocator.free(self.bookmarks.items[i].description);
                _ = self.bookmarks.orderedRemove(i);
                try self.save();
                return true;
            }
        }
        return false;
    }

    fn list(self: *const BookmarkStore) []const Bookmark {
        return self.bookmarks.items;
    }

    fn findByFile(self: *const BookmarkStore, filepath: []const u8) []const Bookmark {
        var results = std.ArrayList(Bookmark).init(self.allocator);
        for (self.bookmarks.items) |b| {
            if (mem.eql(u8, b.filepath, filepath)) {
                results.append(b) catch continue;
            }
        }
        return results.items;
    }

    fn fuzzySearch(self: *const BookmarkStore, query: []const u8) []const Bookmark {
        if (query.len == 0) return self.bookmarks.items;

        var results = std.ArrayList(Bookmark).init(self.allocator);
        for (self.bookmarks.items) |b| {
            if (fuzzyMatch(query, b.filepath) or fuzzyMatch(query, b.description)) {
                results.append(b) catch continue;
            }
        }
        return results.items;
    }

    fn clear(self: *BookmarkStore) !void {
        for (self.bookmarks.items) |*b| {
            self.allocator.free(b.filepath);
            self.allocator.free(b.description);
        }
        self.bookmarks.clearRetainingCapacity();
        self.next_id = 1;
        try self.save();
    }
};

fn fuzzyMatch(query: []const u8, target: []const u8) bool {
    if (query.len == 0) return true;
    if (target.len == 0) return false;

    var qidx: usize = 0;
    for (target) |c| {
        if (qidx >= query.len) break;
        if (std.ascii.toLower(c) == std.ascii.toLower(query[qidx])) {
            qidx += 1;
        }
    }
    return qidx == query.len;
}

fn getBookmarksPath(allocator: std.mem.Allocator) ![]const u8 {
    const xdg = std.os.getenv("XDG_DATA_HOME") orelse try fs.path.join(allocator, &.{ std.os.getenv("HOME") orelse ".", ".local/share" });
    defer if (xdg.len > 0 and !std.mem.startsWith(u8, xdg, "/")) allocator.free(xdg);

    const base = if (std.mem.startsWith(u8, xdg, "/")) xdg else try fs.path.join(allocator, &.{ std.os.getenv("HOME") orelse ".", ".local/share" });
    return try fs.path.join(allocator, &.{ base, "nvim-bookmarks", "bookmarks.json" });
}

pub fn main() !void {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    const args = try std.process.argsAlloc(allocator);
    defer std.process.argsFree(allocator, args);

    if (args.len < 2) {
        try printUsage();
        return;
    }

    const bookmarks_path = try getBookmarksPath(allocator);
    defer allocator.free(bookmarks_path);

    const dir = fs.path.dirname(bookmarks_path);
    fs.cwd().makePath(dir) catch {};

    var store = try BookmarkStore.init(allocator, bookmarks_path);
    defer store.deinit();

    const cmd = args[1];

    if (mem.eql(u8, cmd, "add") or mem.eql(u8, cmd, "a")) {
        if (args.len < 4) {
            try std.io.getStdErr().writeAll("Usage: nvim-bookmark add <file> <line> [description]\n");
            return error.InvalidArgs;
        }
        const filepath = args[2];
        const line = try std.fmt.parseInt(usize, args[3], 10);
        const description = if (args.len > 4) args[4] else "";

        const id = try store.add(filepath, line, description);
        try std.io.getStdOut().print("Added bookmark #{}\n", .{id});
    } else if (mem.eql(u8, cmd, "remove") or mem.eql(u8, cmd, "rm") or mem.eql(u8, cmd, "d")) {
        if (args.len < 3) {
            try std.io.getStdErr().writeAll("Usage: nvim-bookmark remove <id>\n");
            return error.InvalidArgs;
        }
        const id = try std.fmt.parseInt(usize, args[2], 10);
        if (try store.remove(id)) {
            try std.io.getStdOut().print("Removed bookmark #{}\n", .{id});
        } else {
            try std.io.getStdErr().print("Bookmark #{} not found\n", .{id});
        }
    } else if (mem.eql(u8, cmd, "list") or mem.eql(u8, cmd, "ls") or mem.eql(u8, cmd, "l")) {
        const bookmarks = store.list();
        if (bookmarks.len == 0) {
            try std.io.getStdOut().writeAll("No bookmarks yet.\n");
            return;
        }

        try std.io.getStdOut().writeAll("Bookmarks:\n");
        try std.io.getStdOut().writeAll("----|----------------------------------------|------|------------------\n");
        for (bookmarks) |b| {
            const modified = if (b.description.len > 0) b.description else "-";
            try std.io.getStdOut().print("{:4}|{:40}|{:5}|{}\n", .{
                b.id,
                std.fs.path.basename(b.filepath),
                b.line,
                modified,
            });
        }
    } else if (mem.eql(u8, cmd, "search") or mem.eql(u8, cmd, "s") or mem.eql(u8, cmd, "f")) {
        const query = if (args.len > 2) args[2] else "";
        const results = store.fuzzySearch(query);

        if (results.len == 0) {
            try std.io.getStdOut().writeAll("No bookmarks found.\n");
            return;
        }

        try std.io.getStdOut().print("Found {} bookmark(s):\n", .{results.len});
        for (results) |b| {
            try std.io.getStdOut().print("{}|{}:{} - {s}\n", .{
                b.id,
                b.filepath,
                b.line,
                b.description,
            });
        }
    } else if (mem.eql(u8, cmd, "file") or mem.eql(u8, cmd, "f")) {
        if (args.len < 3) {
            try std.io.getStdErr().writeAll("Usage: nvim-bookmark file <filepath>\n");
            return error.InvalidArgs;
        }
        const filepath = args[2];
        const results = store.findByFile(filepath);

        if (results.len == 0) {
            try std.io.getStdOut().print("No bookmarks in {s}.\n", .{filepath});
            return;
        }

        try std.io.getStdOut().print("Bookmarks in {}:\n", .{filepath});
        for (results) |b| {
            try std.io.getStdOut().print("  {}|{} - {s}\n", .{ b.id, b.line, b.description });
        }
    } else if (mem.eql(u8, cmd, "clear") or mem.eql(u8, cmd, "c")) {
        try store.clear();
        try std.io.getStdOut().writeAll("All bookmarks cleared.\n");
    } else if (mem.eql(u8, cmd, "help") or mem.eql(u8, cmd, "h") or mem.eql(u8, cmd, "-h")) {
        try printUsage();
    } else {
        try std.io.getStdErr().print("Unknown command: {s}\n", .{cmd});
        try printUsage();
    }
}

fn printUsage() !void {
    try std.io.getStdErr().writeAll(
        \\nvim-bookmark - Persistent line bookmarks with fuzzy search
        \\
        \\Usage: nvim-bookmark <command> [options]
        \\
        \\Commands:
        \\  add <file> <line> [desc]    Add bookmark at line
        \\  remove <id>                Remove bookmark by ID
        \\  list                       List all bookmarks
        \\  search [query]             Fuzzy search bookmarks
        \\  file <path>                Show bookmarks for file
        \\  clear                      Clear all bookmarks
        \\  help                       Show this help
        \\
        \\Examples:
        \\  nvim-bookmark add src/main.zig 42 "important function"
        \\  nvim-bookmark search main
        \\  nvim-bookmark list
        \\  nvim-bookmark remove 1
        \\
    );
}
