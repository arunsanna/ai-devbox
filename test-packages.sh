#!/bin/bash

set -e

echo "🧪 Testing AI Container Package Installation"
echo "============================================"

# Colors for output (simplified for container)
RED='[FAIL]'
GREEN='[PASS]'
YELLOW='[WARN]'
NC=''

# Test counter
TESTS_PASSED=0
TESTS_FAILED=0

test_command() {
    local cmd="$1"
    local description="$2"
    
    echo -n "Testing $description... "
    
    if command -v "$cmd" &> /dev/null; then
        echo "${GREEN}"
        ((TESTS_PASSED++))
    else
        echo "${RED}"
        ((TESTS_FAILED++))
        return 1
    fi
}

test_version() {
    local cmd="$1"
    local description="$2"
    
    echo -n "Testing $description version... "
    
    if $cmd &> /dev/null; then
        local version=$($cmd 2>&1 | head -1)
        echo "${GREEN} ($version)"
        ((TESTS_PASSED++))
    else
        echo "${RED}"
        ((TESTS_FAILED++))
        return 1
    fi
}

test_npm_package() {
    local package="$1"
    local description="$2"
    
    echo -n "Testing $description npm package... "
    
    if npm list -g "$package" &> /dev/null; then
        local version=$(npm list -g "$package" 2>/dev/null | grep "$package" | sed 's/.*@//' | sed 's/ .*//')
        echo "${GREEN} (v$version)"
        ((TESTS_PASSED++))
    else
        echo "${RED}"
        ((TESTS_FAILED++))
        return 1
    fi
}

echo
echo "🔧 System Tools"
echo "---------------"
test_command "git" "Git"
test_command "curl" "cURL"
test_command "wget" "wget"
test_command "jq" "jq"
test_command "fzf" "fzf"
test_command "gh" "GitHub CLI"
test_command "delta" "git-delta"
test_command "zsh" "Zsh shell"
test_command "python3" "Python 3"
test_command "pip3" "pip3"

echo
echo "📦 Node.js Environment"
echo "----------------------"
test_command "node" "Node.js"
test_command "npm" "npm"
test_version "node --version" "Node.js"
test_version "npm --version" "npm"

echo
echo "🤖 AI CLI Tools"
echo "---------------"
test_npm_package "@anthropic-ai/claude-code" "Claude Code"
test_npm_package "@openai/codex" "OpenAI Codex"

# Test if the CLI commands are available
echo
echo "🚀 CLI Commands"
echo "---------------"
test_command "claude" "Claude Code CLI"
test_command "codex" "OpenAI Codex CLI"

echo
echo "📊 Test Summary"
echo "==============="
echo "Tests passed: $TESTS_PASSED"
echo "Tests failed: $TESTS_FAILED"

if [ $TESTS_FAILED -eq 0 ]; then
    echo
    echo "🎉 All tests passed! Container is ready to use."
    exit 0
else
    echo
    echo "❌ Some tests failed. Please check the installation."
    exit 1
fi