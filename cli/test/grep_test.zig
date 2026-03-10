const std = @import("std");
const testing = std.testing;
const mem = std.mem;

const GrepOptions = struct {
    ignore_case: bool = false,
    whole_word: bool = false,
    line_number: bool = true,
    count_only: bool = false,
    files_with_matches: bool = false,
};

const GrepSearcher = struct {
    pattern: []const u8,
    opts: GrepOptions,

    fn matchLine(self: *const GrepSearcher, line: []const u8) bool {
        if (self.opts.whole_word) {
            var search_buf: [256]u8 = undefined;
            const search_line = if (self.opts.ignore_case) {
                const len = std.ascii.lowerString(&search_buf, line);
                search_buf[0..len];
            } else line;

            var pos: usize = 0;
            while (pos < search_line.len) {
                const idx = mem.indexOf(u8, search_line[pos..], self.pattern) orelse break;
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
            return mem.indexOf(u8, search_buf[0..len], self.pattern) != null;
        } else {
            return mem.indexOf(u8, line, self.pattern) != null;
        }
    }

    fn shouldIgnore(self: *const GrepSearcher, path: []const u8) bool {
        _ = self;
        const ignored = &[_][]const u8{ "node_modules", ".git", "dist", "build", "target", "__pycache__" };
        for (ignored) |ign| {
            if (mem.containsAtLeast(u8, path, ign.len) and mem.indexOf(u8, path, ign) != null) {
                return true;
            }
        }
        return false;
    }
};

test "grep exact match" {
    var searcher = GrepSearcher{ .pattern = "hello", .opts = .{} };
    try testing.expect(searcher.matchLine("hello world"));
    try testing.expect(!searcher.matchLine("world hello"));
}

test "grep case insensitive" {
    var searcher = GrepSearcher{ .pattern = "hello", .opts = .{ .ignore_case = true } };
    try testing.expect(searcher.matchLine("Hello World"));
    try testing.expect(searcher.matchLine("HELLO"));
    try testing.expect(searcher.matchLine("hello"));
}

test "grep case sensitive by default" {
    var searcher = GrepSearcher{ .pattern = "hello", .opts = .{} };
    try testing.expect(searcher.matchLine("hello"));
    try testing.expect(!searcher.matchLine("Hello"));
    try testing.expect(!searcher.matchLine("HELLO"));
}

test "grep whole word" {
    var searcher = GrepSearcher{ .pattern = "test", .opts = .{ .whole_word = true } };
    try testing.expect(searcher.matchLine("this is a test"));
    try testing.expect(searcher.matchLine("test"));
    try testing.expect(searcher.matchLine("test."));
    try testing.expect(!searcher.matchLine("testing"));
    try testing.expect(!searcher.matchLine("atest"));
}

test "grep no match" {
    var searcher = GrepSearcher{ .pattern = "xyz", .opts = .{} };
    try testing.expect(!searcher.matchLine("hello world"));
}

test "grep empty pattern" {
    var searcher = GrepSearcher{ .pattern = "", .opts = .{} };
    try testing.expect(searcher.matchLine("anything"));
}

test "grep ignore paths" {
    var searcher = GrepSearcher{ .pattern = "test", .opts = .{} };
    try testing.expect(searcher.shouldIgnore("node_modules/test"));
    try testing.expect(searcher.shouldIgnore(".git/test"));
    try testing.expect(searcher.shouldIgnore("dist/build/test"));
    try testing.expect(!searcher.shouldIgnore("src/test"));
}

test "grep substring match" {
    var searcher = GrepSearcher{ .pattern = "test", .opts = .{} };
    try testing.expect(searcher.matchLine("this is a test file"));
    try testing.expect(searcher.matchLine("test"));
    try testing.expect(searcher.matchLine("mytest"));
}
