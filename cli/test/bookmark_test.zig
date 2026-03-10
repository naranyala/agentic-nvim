const std = @import("std");
const testing = std.testing;
const mem = std.mem;

const Bookmark = struct {
    id: usize,
    filepath: []const u8,
    line: usize,
    description: []const u8,
    created_at: i64,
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

test "fuzzy match empty query" {
    try testing.expect(fuzzyMatch("", "test"));
}

test "fuzzy match exact" {
    try testing.expect(fuzzyMatch("test", "test"));
    try testing.expect(fuzzyMatch("main", "main.zig"));
}

test "fuzzy match partial" {
    try testing.expect(fuzzyMatch("mn", "main.zig"));
    try testing.expect(fuzzyMatch("mz", "main.zig"));
}

test "fuzzy match case insensitive" {
    try testing.expect(fuzzyMatch("TEST", "test"));
    try testing.expect(fuzzyMatch("main", "MAIN.zig"));
}

test "fuzzy match no match" {
    try testing.expect(!fuzzyMatch("xyz", "test"));
    try testing.expect(!fuzzyMatch("abc", "main.zig"));
}

test "fuzzy match path" {
    try testing.expect(fuzzyMatch("srctst", "src/test.zig"));
    try testing.expect(fuzzyMatch("testzig", "src/test.zig"));
}

test "bookmark struct creation" {
    const b = Bookmark{
        .id = 1,
        .filepath = "/home/user/project/src/main.zig",
        .line = 42,
        .description = "important function",
        .created_at = 1234567890,
    };
    try testing.expectEqual(@as(usize, 1), b.id);
    try testing.expectEqual(@as(usize, 42), b.line);
    try testing.expectEqualStrings("important function", b.description);
}

test "bookmark filepath extraction" {
    const b = Bookmark{
        .id = 1,
        .filepath = "/home/user/project/src/main.zig",
        .line = 10,
        .description = "",
        .created_at = 0,
    };
    try testing.expect(mem.endsWith(u8, b.filepath, "main.zig"));
}

test "bookmark id comparison" {
    const b1 = Bookmark{ .id = 1, .filepath = "a.zig", .line = 1, .description = "", .created_at = 0 };
    const b2 = Bookmark{ .id = 2, .filepath = "b.zig", .line = 1, .description = "", .created_at = 0 };
    try testing.expect(b1.id < b2.id);
}

test "bookmark line comparison" {
    const b1 = Bookmark{ .id = 1, .filepath = "a.zig", .line = 10, .description = "", .created_at = 0 };
    const b2 = Bookmark{ .id = 2, .filepath = "a.zig", .line = 20, .description = "", .created_at = 0 };
    try testing.expect(b1.line < b2.line);
}

test "bookmark description empty" {
    const b = Bookmark{
        .id = 1,
        .filepath = "test.zig",
        .line = 1,
        .description = "",
        .created_at = 0,
    };
    try testing.expectEqualStrings("", b.description);
}

test "bookmark description search" {
    const b = Bookmark{
        .id = 1,
        .filepath = "test.zig",
        .line = 1,
        .description = "TODO: fix this bug",
        .created_at = 0,
    };
    try testing.expect(fuzzyMatch("todo", b.description));
    try testing.expect(fuzzyMatch("fix", b.description));
    try testing.expect(!fuzzyMatch("done", b.description));
}

test "bookmark filepath search" {
    const b = Bookmark{
        .id = 1,
        .filepath = "src/core/main.zig",
        .line = 1,
        .description = "",
        .created_at = 0,
    };
    try testing.expect(fuzzyMatch("src", b.filepath));
    try testing.expect(fuzzyMatch("main", b.filepath));
    try testing.expect(fuzzyMatch("zig", b.filepath));
    try testing.expect(!fuzzyMatch("test", b.filepath));
}

test "bookmark combined search" {
    const b = Bookmark{
        .id = 1,
        .filepath = "src/utils/helper.zig",
        .line = 100,
        .description = "helper function for parsing",
        .created_at = 0,
    };
    try testing.expect(fuzzyMatch("src", b.filepath));
    try testing.expect(fuzzyMatch("helper", b.description));
    try testing.expect(fuzzyMatch("srcparse", b.filepath ++ b.description));
}
