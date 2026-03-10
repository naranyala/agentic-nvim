const std = @import("std");

const PickOptions = struct {
    hidden: bool = false,
    directories_only: bool = false,
    files_only: bool = false,
    relative: bool = true,
    absolute: bool = false,
    max_depth: usize = 10,
};

pub fn main() !void {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    const args = try std.process.argsAlloc(allocator);
    defer std.process.argsFree(allocator, args);

    var path: []const u8 = ".";
    var opts = PickOptions{};

    var i: usize = 1;
    while (i < args.len) : (i += 1) {
        if (std.mem.eql(u8, args[i], "-a")) {
            opts.absolute = true;
            opts.relative = false;
        } else if (std.mem.eql(u8, args[i], "-h")) {
            opts.hidden = true;
        } else if (std.mem.eql(u8, args[i], "-d")) {
            opts.directories_only = true;
        } else if (std.mem.eql(u8, args[i], "-f")) {
            opts.files_only = true;
        } else if (std.mem.eql(u8, args[i], "-r")) {
            opts.relative = true;
            opts.absolute = false;
        } else if (args[i][0] != '-') {
            path = args[i];
        }
    }

    var picker = FilePicker{
        .allocator = allocator,
        .opts = opts,
        .cwd = try std.fs.cwd().realpathAlloc(allocator, ".");
        defer allocator.free(picker.cwd);
    };

    try picker.walk(path);
    try picker.output();
}

const FilePicker = struct {
    allocator: std.mem.Allocator,
    opts: PickOptions,
    cwd: []const u8,
    files: std.ArrayList([]const u8),

    fn init(alloc: std.mem.Allocator, opts: PickOptions) FilePicker {
        return .{
            .allocator = alloc,
            .opts = opts,
            .cwd = undefined,
            .files = std.ArrayList([]const u8).init(alloc),
        };
    }

    fn walk(self: *FilePicker, path: []const u8) !void {
        const full_path = if (std.fs.path.isAbsolute(path))
            try self.allocator.dupe(u8, path)
        else
            try std.fs.path.join(self.allocator, &.{ self.cwd, path });

        defer self.allocator.free(full_path);

        try self.walkRecursive(full_path, 0);
    }

    fn walkRecursive(self: *FilePicker, path: []const u8, depth: usize) !void {
        if (depth > self.opts.max_depth) return;

        var dir = std.fs.cwd().openDir(path, .{ .iterate = true }) catch return;
        defer dir.close();

        var walker = try dir.walk(self.allocator);
        defer walker.deinit();

        while (try walker.next()) |entry| {
            if (entry.path.len > 2 and entry.path[0] == '.' and !self.opts.hidden) {
                continue;
            }

            if (entry.kind == .file and self.opts.directories_only) continue;
            if (entry.kind == .directory and self.opts.files_only) continue;

            const full_path = try std.fs.path.join(self.allocator, &.{ path, entry.path });
            defer self.allocator.free(full_path);

            const output_path = if (self.opts.absolute)
                full_path
            else
                try std.fs.path.relative(self.allocator, self.cwd, full_path);

            const final_path = try self.allocator.dupe(u8, output_path);
            try self.files.append(final_path);

            if (entry.kind == .directory) {
                try self.walkRecursive(full_path, depth + 1);
            }
        }
    }

    fn output(self: *FilePicker) !void {
        std.sort.sort([]const u8, self.files.items, {}, struct {
            fn lessThan(_: void, a: []const u8, b: []const u8) bool {
                const a_is_dir = std.fs.path.basename(a)[0] != '.' or std.mem.indexOf(u8, a, "/") != null;
                const b_is_dir = std.fs.path.basename(b)[0] != '.' or std.mem.indexOf(u8, b, "/") != null;
                if (a_is_dir != b_is_dir) return a_is_dir;
                return std.ascii.lessThanIgnoreCase(a, b);
            }
        }.lessThan);

        const stdout = std.io.getStdOut().writer();
        for (self.files.items) |file| {
            try stdout.print("{s}\n", .{file});
        }
    }
};
