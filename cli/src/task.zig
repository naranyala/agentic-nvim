const std = @import("std");
const toml = @import("toml");

const Task = struct {
    name: []const u8,
    cmd: []const u8,
    desc: []const u8,
    dir: ?[]const u8 = null,
    env: std.StringArrayHashMap([]const u8),
};

const TaskManager = struct {
    allocator: std.mem.Allocator,
    tasks: std.StringArrayHashMap(Task),

    fn init(alloc: std.mem.Allocator) TaskManager {
        return .{
            .allocator = alloc,
            .tasks = std.StringArrayHashMap(Task).init(alloc),
        };
    }

    fn deinit(self: *TaskManager) void {
        var iter = self.tasks.iterator();
        while (iter.next()) |entry| {
            self.allocator.free(entry.key_ptr.*);
            self.allocator.free(entry.value_ptr.name);
            self.allocator.free(entry.value_ptr.cmd);
            self.allocator.free(entry.value_ptr.desc);
        }
        self.tasks.deinit();
    }

    fn addTask(self: *TaskManager, name: []const u8, cmd: []const u8, desc: []const u8) !void {
        const name_copy = try self.allocator.dupe(u8, name);
        const cmd_copy = try self.allocator.dupe(u8, cmd);
        const desc_copy = try self.allocator.dupe(u8, desc);

        try self.tasks.put(name_copy, .{
            .name = name_copy,
            .cmd = cmd_copy,
            .desc = desc_copy,
            .env = std.StringArrayHashMap([]const u8).init(self.allocator),
        });
    }

    fn run(self: *TaskManager, task_name: []const u8) !void {
        const task = self.tasks.get(task_name) orelse {
            try std.io.getStdErr().print("Task '{s}' not found\n", .{task_name});
            try self.listTasks();
            return error.TaskNotFound;
        };

        const cwd = if (task.dir) |d|
            try std.fs.cwd().openDir(d, .{})
        else
            std.fs.cwd();

        defer if (task.dir != null) cwd.close();

        var arena = std.heap.ArenaAllocator.init(self.allocator);
        defer arena.deinit();

        var child = std.process.Child.init(&.{ "/bin/sh", "-c", task.cmd }, arena.allocator());
        child.cwd_dir = cwd;
        child.stdin_behavior = .inherit;
        child.stdout_behavior = .inherit;
        child.stderr_behavior = .inherit;

        const term = try child.spawn();
        const status = try term.wait();

        if (status != 0) {
            try std.io.getStdErr().print("Task '{s}' exited with code {}\n", .{ task_name, status });
            std.process.exit(@intCast(status));
        }
    }

    fn listTasks(self: *TaskManager) !void {
        const stdout = std.io.getStdOut().writer();
        try stdout.writeAll("Available tasks:\n");

        var iter = self.tasks.iterator();
        while (iter.next()) |entry| {
            try stdout.print("  {s} - {s}\n", .{ entry.key_ptr.*, entry.value_ptr.desc });
        }
    }
};

pub fn main() !void {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    const args = try std.process.argsAlloc(allocator);
    defer std.process.argsFree(allocator, args);

    var manager = TaskManager.init(allocator);
    defer manager.deinit();

    try manager.addTask("build", "zig build", "Build the project");
    try manager.addTask("test", "zig test", "Run tests");
    try manager.addTask("run", "zig build run", "Build and run");
    try manager.addTask("clean", "rm -rf zig-out", "Clean build artifacts");
    try manager.addTask("fmt", "zig fmt .", "Format code");
    try manager.addTask("lint", "zig build lint", "Run linter");

    try manager.addTask("deps", "zig build deps", "Install dependencies");
    try manager.addTask("update", "zig build update", "Update dependencies");

    try manager.addTask("nvim", "nvim .", "Open Neovim");
    try manager.addTask("vim", "vim .", "Open Vim");

    try manager.addTask("git", "git status", "Git status");
    try manager.addTask("gits", "git status -s", "Git short status");
    try manager.addTask("gitd", "git diff", "Git diff");
    try manager.addTask("gitl", "git log --oneline -10", "Git log");

    if (args.len < 2) {
        try manager.listTasks();
        return;
    }

    const task_name = args[1];
    try manager.run(task_name);
}
