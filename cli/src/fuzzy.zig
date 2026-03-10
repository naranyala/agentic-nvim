const std = @import("std");
const builtin = @import("builtin");

const FuzzyEngine = struct {
    score: i32,
    index: usize,

    fn match(query: []const u8, target: []const u8) i32 {
        if (query.len == 0) return 0;
        if (target.len == 0) return -1;

        var qidx: usize = 0;
        var score: i32 = 0;
        var prev_match: usize = 0;
        var consecutive: i32 = 0;
        var first_char_bonus: bool = true;

        for (target, 0..) |c, tidx| {
            if (qidx >= query.len) break;

            const qc = std.ascii.toLower(query[qidx]);
            const tc = std.ascii.toLower(c);

            if (qc == tc) {
                if (tidx == 0) {
                    score += 15;
                } else if (tidx == prev_match + 1) {
                    consecutive += 1;
                    score += consecutive * 10;
                } else {
                    consecutive = 0;
                }

                if (target[tidx - 1] == '/' or target[tidx - 1] == '.' or target[tidx - 1] == '_') {
                    score += 25;
                }

                qidx += 1;
                prev_match = tidx;
            }
        }

        if (qidx < query.len) return -1;
        return score;
    }
};

pub fn main() !void {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    const args = try std.process.argsAlloc(allocator);
    defer std.process.argsFree(allocator, args);

    var query: []const u8 = "";
    var case_sensitive = false;
    var show_scores = false;

    var i: usize = 1;
    while (i < args.len) : (i += 1) {
        if (std.mem.eql(u8, args[i], "-i")) {
            case_sensitive = false;
        } else if (std.mem.eql(u8, args[i], "-s")) {
            show_scores = true;
        } else if (std.mem.eql(u8, args[i], "--")) {
            i += 1;
            break;
        } else if (args[i][0] == '-') {
            // skip unknown flags
        } else {
            break;
        }
    }

    if (i < args.len) {
        query = args[i];
    }

    var lines = std.ArrayList([]const u8).init(allocator);
    defer lines.deinit();

    const stdin = std.io.getStdIn();
    var reader = stdin.reader();

    var buf: [4096]u8 = undefined;
    while (true) {
        const n = reader.read(&buf) catch break;
        if (n == 0) break;

        const line = try allocator.dupe(u8, buf[0..n]);
        const trimmed = std.mem.trimRight(u8, line, "\r\n");
        if (trimmed.len > 0) {
            try lines.append(trimmed);
        }
    }

    var results = std.ArrayList(struct { i32, []const u8 }).init(allocator);
    defer results.deinit();

    for (lines.items) |line| {
        const score = if (query.len == 0)
            0
        else
            FuzzyEngine.match(query, line);

        if (score >= 0) {
            try results.append(.{ score, line });
        }
    }

    std.sort.sort(struct { i32, []const u8 }, results.items, {}, struct {
        fn lessThan(_: void, a: struct { i32, []const u8 }, b: struct { i32, []const u8 }) bool {
            return a[0] > b[0];
        }
    }.lessThan);

    const stdout = std.io.getStdOut().writer();
    for (results.items) |result| {
        if (show_scores) {
            try stdout.print("{d:4} | {s}\n", .{ result[0], result[1] });
        } else {
            try stdout.print("{s}\n", .{result[1]});
        }
    }
}
