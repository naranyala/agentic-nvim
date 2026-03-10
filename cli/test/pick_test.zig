const std = @import("std");
const testing = std.testing;
const mem = std.mem;
const path = std.fs.path;

const PickOptions = struct {
    hidden: bool = false,
    directories_only: bool = false,
    files_only: bool = false,
};

test "pick options defaults" {
    const opts = PickOptions{};
    try testing.expect(!opts.hidden);
    try testing.expect(!opts.directories_only);
    try testing.expect(!opts.files_only);
}

test "pick options custom" {
    const opts = PickOptions{ .hidden = true, .directories_only = true };
    try testing.expect(opts.hidden);
    try testing.expect(opts.directories_only);
    try testing.expect(!opts.files_only);
}

test "path is absolute" {
    try testing.expect(path.isAbsolute("/home/user/file.txt"));
    try testing.expect(path.isAbsolute("C:\\Users\\file.txt"));
    try testing.expect(!path.isAbsolute("relative/file.txt"));
}

test "path basename" {
    try testing.expectEqualStrings("file.txt", path.basename("/home/user/file.txt"));
    try testing.expectEqualStrings("file.txt", path.basename("relative/path/file.txt"));
    try testing.expectEqualStrings("", path.basename("/"));
}

test "path dirname" {
    try testing.expectEqualStrings("/home/user", path.dirname("/home/user/file.txt"));
    try testing.expectEqualStrings("relative/path", path.dirname("relative/path/file.txt"));
    try testing.expectEqualStrings(".", path.dirname("file.txt"));
}

test "path extension" {
    try testing.expectEqualStrings(".txt", path.extension("file.txt"));
    try testing.expectEqualStrings(".zig", path.extension("main.zig"));
    try testing.expectEqualStrings("", path.extension("README"));
}

test "path join" {
    const joined = path.join(testing.allocator, &.{ "dir", "subdir", "file.txt" });
    defer testing.allocator.free(joined);
    try testing.expectEqualStrings("dir/subdir/file.txt", joined);
}

test "path join with absolute" {
    const joined = path.join(testing.allocator, &.{ "/abs", "rel" });
    defer testing.allocator.free(joined);
    try testing.expectEqualStrings("/abs/rel", joined);
}
