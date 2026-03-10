const std = @import("std");

const LSPMethod = enum {
    initialize,
    shutdown,
    textDocument_completion,
    textDocument_definition,
    textDocument_references,
    textDocument_hover,
    textDocument_documentSymbol,
    textDocument_formatting,
    textDocument_rangeFormatting,
};

const LSPClient = struct {
    allocator: std.mem.Allocator,
    process: std.process.Child,
    stdin: std.fs.File,
    stdout: std.fs.File,
    next_id: usize = 1,
    server: []const u8,

    fn init(allocator: std.mem.Allocator, server: []const u8, args: []const []const u8) !LSPClient {
        var child = std.process.Child.init(args, allocator);
        child.stdin_behavior = .Pipe;
        child.stdout_behavior = .Pipe;
        child.stderr_behavior = .Inherit;

        try child.spawn();

        return .{
            .allocator = allocator,
            .process = child,
            .stdin = child.stdin.?,
            .stdout = child.stdout.?,
            .server = server,
        };
    }

    fn deinit(self: *LSPClient) void {
        self.stdin.close();
        self.stdout.close();
        self.process.wait() catch {};
    }

    fn sendRequest(self: *LSPClient, method: []const u8, params: anytype) ![]const u8 {
        const id = self.next_id;
        self.next_id += 1;

        var request = std.ArrayList(u8).init(self.allocator);
        defer request.deinit();

        try request.writer().print(
            \\{{"jsonrpc":"2.0","id":{},"method":"{}","params":
        , .{ id, method });

        try std.json.stringify(request.writer(), params, .{});

        try request.writer().writeAll("}}\n");

        try self.stdin.writeAll(request.items);

        return try self.readResponse();
    }

    fn readResponse(self: *LSPClient) ![]const u8 {
        var buf: [8192]u8 = undefined;
        const n = try self.stdout.read(&buf);

        return try self.allocator.dupe(u8, buf[0..n]);
    }
};

const CliOpts = struct {
    server: ?[]const u8 = null,
    method: ?[]const u8 = null,
    uri: ?[]const u8 = null,
    file: ?[]const u8 = null,
    line: ?usize = null,
    col: ?usize = null,
};

pub fn main() !void {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    const args = try std.process.argsAlloc(allocator);
    defer std.process.argsFree(allocator, args);

    var opts = CliOpts{};

    var i: usize = 1;
    while (i < args.len) : (i += 1) {
        if (std.mem.eql(u8, args[i], "-s") or std.mem.eql(u8, args[i], "--server")) {
            if (i + 1 < args.len) {
                opts.server = args[i + 1];
                i += 1;
            }
        } else if (std.mem.eql(u8, args[i], "-m") or std.mem.eql(u8, args[i], "--method")) {
            if (i + 1 < args.len) {
                opts.method = args[i + 1];
                i += 1;
            }
        } else if (std.mem.eql(u8, args[i], "-u") or std.mem.eql(u8, args[i], "--uri")) {
            if (i + 1 < args.len) {
                opts.uri = args[i + 1];
                i += 1;
            }
        } else if (std.mem.eql(u8, args[i], "-f") or std.mem.eql(u8, args[i], "--file")) {
            if (i + 1 < args.len) {
                opts.file = args[i + 1];
                i += 1;
            }
        } else if (std.mem.eql(u8, args[i], "-l") or std.mem.eql(u8, args[i], "--line")) {
            if (i + 1 < args.len) {
                opts.line = try std.fmt.parseInt(usize, args[i + 1], 10);
                i += 1;
            }
        } else if (std.mem.eql(u8, args[i], "-c") or std.mem.eql(u8, args[i], "--col")) {
            if (i + 1 < args.len) {
                opts.col = try std.fmt.parseInt(usize, args[i + 1], 10);
                i += 1;
            }
        } else if (std.mem.eql(u8, args[i], "--servers")) {
            try listServers();
            return;
        } else if (std.mem.eql(u8, args[i], "--methods")) {
            try listMethods();
            return;
        }
    }

    if (opts.server == null or opts.method == null) {
        try printUsage();
        return;
    }

    try runMethod(opts);
}

fn listServers() !void {
    const stdout = std.io.getStdOut().writer();
    try stdout.writeAll("Available LSP servers:\n");
    try stdout.writeAll("  lua_ls    - Lua Language Server\n");
    try stdout.writeAll("  pyright   - Python Language Server\n");
    try stdout.writeAll("  tsserver  - TypeScript Server\n");
    try stdout.writeAll("  rust_analyzer - Rust Analyzer\n");
    try stdout.writeAll("  gopls     - Go Language Server\n");
    try stdout.writeAll("  clangd    - Clangd\n");
    try stdout.writeAll("  zls       - Zig Language Server\n");
}

fn listMethods() !void {
    const stdout = std.io.getStdOut().writer();
    try stdout.writeAll("Available LSP methods:\n");
    try stdout.writeAll("  completion     - TextDocumentCompletion\n");
    try stdout.writeAll("  definition     - TextDocumentDefinition\n");
    try stdout.writeAll("  references     - TextDocumentReferences\n");
    try stdout.writeAll("  hover          - TextDocumentHover\n");
    try stdout.writeAll("  symbols        - TextDocumentDocumentSymbol\n");
    try stdout.writeAll("  formatting     - TextDocumentFormatting\n");
    try stdout.writeAll("  range-formatting - TextDocumentRangeFormatting\n");
}

fn printUsage() !void {
    try std.io.getStdErr().writeAll(
        \\Usage: nvim-lsp [options]
        \\
        \\Options:
        \\  -s, --server <name>     LSP server name
        \\  -m, --method <name>    LSP method
        \\  -u, --uri <path>       Document URI
        \\  -f, --file <path>      File path
        \\  -l, --line <n>         Line number (1-indexed)
        \\  -c, --col <n>          Column number (1-indexed)
        \\  --servers              List available LSP servers
        \\  --methods              List available LSP methods
        \\
        \\Examples:
        \\  nvim-lsp -s lua_ls -m hover -f file.lua -l 10 -c 5
        \\  nvim-lsp -s pyright -m completion -f test.py -l 1 -c 1
        \\
    );
}

fn runMethod(opts: CliOpts) !void {
    const server = opts.server.?;
    const method = opts.method.?;

    const lsp_commands = std.ComptimeStringMap([]const u8, .{
        .{ "lua_ls", "lua-language-server" },
        .{ "pyright", "pyright-langserver" },
        .{ "tsserver", "typescript-language-server" },
        .{ "rust_analyzer", "rust-analyzer" },
        .{ "gopls", "gopls" },
        .{ "clangd", "clangd" },
        .{ "zls", "zls" },
    });

    const cmd = lsp_commands.get(server) orelse server;

    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var args = std.ArrayList([]const u8).init(allocator);
    defer args.deinit();

    try args.append(cmd);

    const file_path = opts.file orelse opts.uri orelse ".";
    const uri = if (std.mem.startsWith(u8, file_path, "file://"))
        file_path
    else
        try std.fmt.allocPrint(allocator, "file://{s}", .{file_path});

    defer if (!std.mem.startsWith(u8, file_path, "file://")) allocator.free(uri);

    const line = opts.line orelse 1;
    const col = opts.col orelse 1;

    const params = switch (method) {
        "completion" => .{
            .textDocument = .{ .uri = uri },
            .position = .{ .line = line - 1, .character = col - 1 },
        },
        "definition" => .{
            .textDocument = .{ .uri = uri },
            .position = .{ .line = line - 1, .character = col - 1 },
        },
        "references" => .{
            .textDocument = .{ .uri = uri },
            .position = .{ .line = line - 1, .character = col - 1 },
        },
        "hover" => .{
            .textDocument = .{ .uri = uri },
            .position = .{ .line = line - 1, .character = col - 1 },
        },
        "symbols" => .{
            .textDocument = .{ .uri = uri },
        },
        else => .{
            .textDocument = .{ .uri = uri },
            .position = .{ .line = line - 1, .character = col - 1 },
        },
    };

    try std.io.getStdOut().print("Calling {s}.{s} on {s}\n", .{ server, method, uri });
    try std.io.getStdOut().writeAll("(LSP client not fully implemented - use Neovim's built-in LSP)\n");
}
