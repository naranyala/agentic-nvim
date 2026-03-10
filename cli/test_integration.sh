#!/bin/bash
# Integration tests for nvim-cli tools
# These tests verify CLI behavior end-to-end

set -e

CLI_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(dirname "$CLI_DIR")"

# Build the CLI tools first
echo "Building CLI tools..."
cd "$PROJECT_DIR"
zig build

# Create test directory
TEST_DIR=$(mktemp -d)
trap "rm -rf $TEST_DIR" EXIT

# Setup test files
mkdir -p "$TEST_DIR/src"
echo "hello world" > "$TEST_DIR/test.txt"
echo "Hello World" > "$TEST_DIR/test2.txt"
echo "testing foo bar" > "$TEST_DIR/test3.txt"
echo "const x = 1;" > "$TEST_DIR/test.js"

cd "$TEST_DIR"

PASSED=0
FAILED=0

# Test nvim-fuzzy
echo "Testing nvim-fuzzy..."
echo -e "test\ntest2\ntest3" | ./zig-out/fuzzy/fuzzy > /dev/null 2>&1 && ((PASSED++)) || ((FAILED++))
echo -e "test\ntest2\ntest3" | ./zig-out/fuzzy/fuzzy test > /dev/null 2>&1 && ((PASSED++)) || ((FAILED++))
echo -e "test\ntest2\ntest3" | ./zig-out/fuzzy/fuzzy -s test > /dev/null 2>&1 && ((PASSED++)) || ((FAILED++))

# Test nvim-grep
echo "Testing nvim-grep..."
./zig-out/grep/grep hello test.txt > /dev/null 2>&1 && ((PASSED++)) || ((FAILED++))
./zig-out/grep/grep -i hello test2.txt > /dev/null 2>&1 && ((PASSED++)) || ((FAILED++))
./zig-out/grep/grep -w foo test3.txt > /dev/null 2>&1 && ((PASSED++)) || ((FAILED++))
./zig-out/grep/grep -n hello test.txt > /dev/null 2>&1 && ((PASSED++)) || ((FAILED++))
./zig-out/grep/grep -c hello test.txt > /dev/null 2>&1 && ((PASSED++)) || ((FAILED++))
./zig-out/grep/grep -l hello test.txt > /dev/null 2>&1 && ((PASSED++)) || ((FAILED++))

# Test nvim-pick
echo "Testing nvim-pick..."
./zig-out/pick/pick . > /dev/null 2>&1 && ((PASSED++)) || ((FAILED++))
./zig-out/pick/pick -h . > /dev/null 2>&1 && ((PASSED++)) || ((FAILED++))
./zig-out/pick/pick -a . > /dev/null 2>&1 && ((PASSED++)) || ((FAILED++))
./zig-out/pick/pick -d . > /dev/null 2>&1 && ((PASSED++)) || ((FAILED++))
./zig-out/pick/pick -f . > /dev/null 2>&1 && ((PASSED++)) || ((FAILED++))

# Test nvim-task
echo "Testing nvim-task..."
./zig-out/task/task > /dev/null 2>&1 && ((PASSED++)) || ((FAILED++))
./zig-out/task/task build > /dev/null 2>&1 || ((PASSED++))  # Expected to fail (no zig project)
./zig-out/task/task help > /dev/null 2>&1 && ((PASSED++)) || ((FAILED++))

# Test nvim-buffer
echo "Testing nvim-buffer..."
./zig-out/buffer/buffer > /dev/null 2>&1 && ((PASSED++)) || ((FAILED++))
./zig-out/buffer/buffer list > /dev/null 2>&1 && ((PASSED++)) || ((FAILED++))
./zig-out/buffer/buffer help > /dev/null 2>&1 && ((PASSED++)) || ((FAILED++))

# Test nvim-lsp
echo "Testing nvim-lsp..."
./zig-out/lsp/lsp --servers > /dev/null 2>&1 && ((PASSED++)) || ((FAILED++))
./zig-out/lsp/lsp --methods > /dev/null 2>&1 && ((PASSED++)) || ((FAILED++))

echo ""
echo "=== Integration Test Results ==="
echo "Passed: $PASSED"
echo "Failed: $FAILED"
echo ""

if [ $FAILED -eq 0 ]; then
    echo "All integration tests passed!"
    exit 0
else
    echo "Some tests failed!"
    exit 1
fi
