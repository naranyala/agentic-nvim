#!/bin/bash
# Test runner script for nvim-cli tools
# Run with: ./test_runner.sh [test_name]

set -e

CLI_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(dirname "$CLI_DIR")"

echo "=== NVIM-CLI Test Suite ==="
echo "Project: $PROJECT_DIR"
echo ""

# Check if zig is installed
if ! command -v zig &> /dev/null; then
    echo "ERROR: Zig is not installed"
    echo "Please install Zig from https://ziglang.org/"
    echo ""
    echo "On Linux/macOS:"
    echo "  curl -L https://ziglang.org/download/index.json | jq -r '.[] | select(.version) | .tarball' | head -1 | xargs curl | tar xj"
    echo "  export PATH=\$PWD/zig-\$VERSION-\$OS-\$ARCH:\$PATH"
    exit 1
fi

echo "Zig version: $(zig version)"
echo ""

# Build first
echo "Building CLI tools..."
cd "$PROJECT_DIR"
zig build

echo ""
echo "All CLI tools built successfully!"
echo ""

# Run tests
echo "Running tests..."
zig test cli/test/fuzzy_test.zig cli/src/fuzzy.zig -lc
echo "✓ fuzzy_test passed"

zig test cli/test/grep_test.zig cli/src/grep.zig -lc
echo "✓ grep_test passed"

zig test cli/test/pick_test.zig -lc
echo "✓ pick_test passed"

zig test cli/test/task_test.zig -lc
echo "✓ task_test passed"

zig test cli/test/buffer_test.zig -lc
echo "✓ buffer_test passed"

zig test cli/test/lsp_test.zig cli/src/lsp.zig -lc
echo "✓ lsp_test passed"

zig test cli/test/bookmark_test.zig -lc
echo "✓ bookmark_test passed"

echo ""
echo "=== All tests passed! ==="
