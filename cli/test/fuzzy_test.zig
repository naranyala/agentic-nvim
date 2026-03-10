const std = @import("std");
const testing = std.testing;
const mem = std.mem;
const ascii = std.ascii;

const FuzzyEngine = struct {
    fn match(query: []const u8, target: []const u8) i32 {
        if (query.len == 0) return 0;
        if (target.len == 0) return -1;

        var qidx: usize = 0;
        var score: i32 = 0;
        var prev_match: usize = 0;
        var consecutive: i32 = 0;

        for (target, 0..) |c, tidx| {
            if (qidx >= query.len) break;

            const qc = ascii.toLower(query[qidx]);
            const tc = ascii.toLower(c);

            if (qc == tc) {
                if (tidx == 0) {
                    score += 15;
                } else if (tidx == prev_match + 1) {
                    consecutive += 1;
                    score += consecutive * 10;
                } else {
                    consecutive = 0;
                }

                if (tidx > 0 and (target[tidx - 1] == '/' or target[tidx - 1] == '.' or target[tidx - 1] == '_')) {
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

test "fuzzy match empty query" {
    const score = FuzzyEngine.match("", "test");
    try testing.expectEqual(@as(i32, 0), score);
}

test "fuzzy match empty target" {
    const score = FuzzyEngine.match("test", "");
    try testing.expectEqual(@as(i32, -1), score);
}

test "fuzzy match exact" {
    const score = FuzzyEngine.match("test", "test");
    try testing.expect(score > 0);
}

test "fuzzy match partial prefix" {
    const score = FuzzyEngine.match("te", "test");
    try testing.expect(score > 0);
}

test "fuzzy match case insensitive" {
    const score1 = FuzzyEngine.match("test", "Test");
    const score2 = FuzzyEngine.match("TEST", "test");
    try testing.expect(score1 > 0);
    try testing.expect(score2 > 0);
}

test "fuzzy match no match" {
    const score = FuzzyEngine.match("xyz", "test");
    try testing.expectEqual(@as(i32, -1), score);
}

test "fuzzy match path separator bonus" {
    const score1 = FuzzyEngine.match("src", "src/main.zig");
    const score2 = FuzzyEngine.match("src", "main.c");
    try testing.expect(score1 > score2);
}

test "fuzzy match first char bonus" {
    const score = FuzzyEngine.match("t", "test");
    try testing.expect(score >= 15);
}

test "fuzzy match consecutive bonus" {
    const score = FuzzyEngine.match("te", "test");
    try testing.expect(score > 15);
}

test "fuzzy match skip characters" {
    const score = FuzzyEngine.match("ts", "test");
    try testing.expect(score > 0);
}
