const std = @import("std");
const testing = std.testing;
const mem = std.mem;
const json = std.json;

const Buffer = struct {
    id: usize,
    name: []const u8,
    modified: bool,
};

test "buffer struct creation" {
    const buf = Buffer{
        .id = 1,
        .name = "test.lua",
        .modified = true,
    };
    try testing.expectEqual(@as(usize, 1), buf.id);
    try testing.expectEqualStrings("test.lua", buf.name);
    try testing.expect(buf.modified);
}

test "buffer struct defaults" {
    const buf = Buffer{
        .id = 0,
        .name = "",
        .modified = false,
    };
    try testing.expectEqual(@as(usize, 0), buf.id);
    try testing.expectEqualStrings("", buf.name);
    try testing.expect(!buf.modified);
}

test "buffer id comparison" {
    const buf1 = Buffer{ .id = 1, .name = "a.lua", .modified = false };
    const buf2 = Buffer{ .id = 2, .name = "b.lua", .modified = false };
    try testing.expect(buf1.id < buf2.id);
}

test "buffer name comparison" {
    const buf1 = Buffer{ .id = 1, .name = "a.lua", .modified = false };
    const buf2 = Buffer{ .id = 2, .name = "b.lua", .modified = false };
    try testing.expect(mem.lessThan(u8, buf1.name, buf2.name));
}

test "buffer modified status" {
    const buf1 = Buffer{ .id = 1, .name = "test.lua", .modified = true };
    const buf2 = Buffer{ .id = 2, .name = "test.lua", .modified = false };
    try testing.expect(buf1.modified != buf2.modified);
}

test "buffer list iteration" {
    const buffers = &[_]Buffer{
        .{ .id = 1, .name = "a.lua", .modified = false },
        .{ .id = 2, .name = "b.lua", .modified = true },
        .{ .id = 3, .name = "c.lua", .modified = false },
    };

    var count: usize = 0;
    for (buffers) |buf| {
        _ = buf;
        count += 1;
    }
    try testing.expectEqual(@as(usize, 3), count);
}

test "buffer find by id" {
    const buffers = &[_]Buffer{
        .{ .id = 1, .name = "a.lua", .modified = false },
        .{ .id = 2, .name = "b.lua", .modified = true },
        .{ .id = 3, .name = "c.lua", .modified = false },
    };

    const target_id: usize = 2;
    var found: ?*const Buffer = null;
    for (buffers) |*buf| {
        if (buf.id == target_id) {
            found = buf;
            break;
        }
    }

    try testing.expect(found != null);
    try testing.expectEqualStrings("b.lua", found.?.name);
}

test "buffer filter modified" {
    const buffers = &[_]Buffer{
        .{ .id = 1, .name = "a.lua", .modified = false },
        .{ .id = 2, .name = "b.lua", .modified = true },
        .{ .id = 3, .name = "c.lua", .modified = false },
        .{ .id = 4, .name = "d.lua", .modified = true },
    };

    var modified_count: usize = 0;
    for (buffers) |buf| {
        if (buf.modified) {
            modified_count += 1;
        }
    }
    try testing.expectEqual(@as(usize, 2), modified_count);
}
