const std = @import("std");
const testing = std.testing;
const mem = std.mem;

const LSPMethod = enum {
    initialize,
    shutdown,
    textDocument_completion,
    textDocument_definition,
    textDocument_references,
    textDocument_hover,
    textDocument_documentSymbol,
    textDocument_formatting,
};

test "lsp method enum" {
    try testing.expectEqual(@as(u32, 0), @intFromEnum(LSPMethod.initialize));
    try testing.expectEqual(@as(u32, 1), @intFromEnum(LSPMethod.shutdown));
    try testing.expectEqual(@as(u32, 2), @intFromEnum(LSPMethod.textDocument_completion));
}

test "lsp method names" {
    try testing.expectEqualStrings("initialize", @tagName(LSPMethod.initialize));
    try testing.expectEqualStrings("textDocument_definition", @tagName(LSPMethod.textDocument_definition));
    try testing.expectEqualStrings("textDocument_hover", @tagName(LSPMethod.textDocument_hover));
}

const LSPPosition = struct {
    line: usize,
    character: usize,
};

const LSPTextDocumentIdentifier = struct {
    uri: []const u8,
};

const LSPTextDocumentPositionParams = struct {
    textDocument: LSPTextDocumentIdentifier,
    position: LSPPosition,
};

test "lsp position creation" {
    const pos = LSPPosition{ .line = 10, .character = 5 };
    try testing.expectEqual(@as(usize, 10), pos.line);
    try testing.expectEqual(@as(usize, 5), pos.character);
}

test "lsp position zero based" {
    const pos = LSPPosition{ .line = 0, .character = 0 };
    try testing.expectEqual(@as(usize, 0), pos.line);
    try testing.expectEqual(@as(usize, 0), pos.character);
}

test "lsp text document identifier" {
    const doc = LSPTextDocumentIdentifier{ .uri = "file:///home/user/test.lua" };
    try testing.expect(mem.startsWith(u8, doc.uri, "file://"));
    try testing.expect(mem.endsWith(u8, doc.uri, "test.lua"));
}

test "lsp text document position params" {
    const params = LSPTextDocumentPositionParams{
        .textDocument = .{ .uri = "file:///test.lua" },
        .position = .{ .line = 5, .character = 10 },
    };
    try testing.expectEqualStrings("file:///test.lua", params.textDocument.uri);
    try testing.expectEqual(@as(usize, 5), params.position.line);
    try testing.expectEqual(@as(usize, 10), params.position.character);
}

test "lsp uri parsing" {
    const uri = "file:///home/user/project/src/main.zig";
    const path = uri[7..];
    try testing.expectEqualStrings("/home/user/project/src/main.zig", path);
}

test "lsp line to zero based conversion" {
    const one_based: usize = 1;
    const zero_based = one_based - 1;
    try testing.expectEqual(@as(usize, 0), zero_based);
}

test "lsp column to zero based conversion" {
    const one_based: usize = 10;
    const zero_based = one_based - 1;
    try testing.expectEqual(@as(usize, 9), zero_based);
}

test "lsp server names" {
    const servers = &[_][]const u8{
        "lua_ls",
        "pyright",
        "tsserver",
        "rust_analyzer",
        "gopls",
        "clangd",
        "zls",
    };
    try testing.expectEqual(@as(usize, 7), servers.len);
}

test "lsp server command mapping" {
    const commands = std.ComptimeStringMap([]const u8, .{
        .{ "lua_ls", "lua-language-server" },
        .{ "pyright", "pyright-langserver" },
        .{ "zls", "zls" },
    });

    try testing.expectEqualStrings("lua-language-server", commands.get("lua_ls").?);
    try testing.expectEqualStrings("pyright-langserver", commands.get("pyright").?);
    try testing.expectEqualStrings("zls", commands.get("zls").?);
}
