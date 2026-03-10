const std = @import("std");
const testing = std.testing;
const mem = std.mem;

const Task = struct {
    name: []const u8,
    cmd: []const u8,
    desc: []const u8,
};

test "task struct creation" {
    const task = Task{
        .name = "build",
        .cmd = "zig build",
        .desc = "Build the project",
    };
    try testing.expectEqualStrings("build", task.name);
    try testing.expectEqualStrings("zig build", task.cmd);
    try testing.expectEqualStrings("Build the project", task.desc);
}

test "task name matching" {
    const task_name = "build";
    const search = "build";
    try testing.expect(mem.eql(u8, task_name, search));
}

test "task name not matching" {
    const task_name = "build";
    const search = "test";
    try testing.expect(!mem.eql(u8, task_name, search));
}

test "task cmd parsing simple" {
    const cmd = "zig build";
    const parts = mem.split(u8, cmd, " ");
    const first = parts.first();
    try testing.expectEqualStrings("zig", first);
}

test "task cmd parsing multiple" {
    const cmd = "zig build test -Doptimize=ReleaseSafe";
    var parts = mem.split(u8, cmd, " ");
    try testing.expectEqualStrings("zig", parts.first());
    try testing.expectEqualStrings("build", parts.next().?);
    try testing.expectEqualStrings("test", parts.next().?);
    try testing.expectEqualStrings("-Doptimize=ReleaseSafe", parts.next().?);
}

test "task description formatting" {
    const desc = "Build the project with optimizations";
    try testing.expect(mem.containsAtLeast(u8, desc, 5));
    try testing.expect(mem.startsWith(u8, desc, "Build"));
}

test "task list common tasks" {
    const common_tasks = &[_]Task{
        .{ .name = "build", .cmd = "zig build", .desc = "Build the project" },
        .{ .name = "test", .cmd = "zig test", .desc = "Run tests" },
        .{ .name = "run", .cmd = "zig build run", .desc = "Build and run" },
        .{ .name = "clean", .cmd = "rm -rf zig-out", .desc = "Clean build artifacts" },
        .{ .name = "fmt", .cmd = "zig fmt .", .desc = "Format code" },
    };

    try testing.expectEqual(@as(usize, 5), common_tasks.len);

    var found_build = false;
    for (common_tasks) |task| {
        if (mem.eql(u8, task.name, "build")) {
            found_build = true;
            break;
        }
    }
    try testing.expect(found_build);
}
