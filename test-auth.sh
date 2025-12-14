#!/bin/bash

echo "🔐 Testing API Key Configuration"
echo "================================"

# Test if environment variables are set
echo
echo "Environment Variables:"
echo "ANTHROPIC_API_KEY: ${ANTHROPIC_API_KEY:+[SET]}${ANTHROPIC_API_KEY:-[NOT SET]}"
echo "OPENAI_API_KEY: ${OPENAI_API_KEY:+[SET]}${OPENAI_API_KEY:-[NOT SET]}"

echo
echo "Claude Code Configuration:"
# Check if claude can be invoked without login screen
if command -v claude &> /dev/null; then
    echo "✓ Claude Code CLI is available"
    # Test claude version (should work without auth)
    claude --version 2>/dev/null && echo "✓ Claude version accessible"
else
    echo "✗ Claude Code CLI not found"
fi

echo
echo "OpenAI Codex Configuration:"
if command -v codex &> /dev/null; then
    echo "✓ OpenAI Codex CLI is available"
    codex --version 2>/dev/null && echo "✓ Codex version accessible"
else
    echo "✗ OpenAI Codex CLI not found"
fi

echo
echo "Configuration Files:"
echo "~/.anthropic directory: $(ls -la ~/.anthropic 2>/dev/null || echo 'Not found')"
echo
echo "Claude settings.json:"
if [ -f ~/.claude/settings.json ]; then
    echo "✓ settings.json exists"
    echo "Content preview: $(head -3 ~/.claude/settings.json | tr '\n' ' ')"
else
    echo "✗ settings.json not found"
fi

echo
echo "To use Claude Code with your API key:"
echo "1. Set ANTHROPIC_API_KEY environment variable"
echo "2. Run: claude"
echo
echo "To use OpenAI Codex with your API key:"
echo "1. Set OPENAI_API_KEY environment variable" 
echo "2. Run: codex"