#!/bin/bash

# Configure Claude Code settings.json with API key from environment
CLAUDE_SETTINGS_FILE="/home/devuser/.claude/settings.json"

# Create settings.json with API key if ANTHROPIC_API_KEY is set
if [ -n "$ANTHROPIC_API_KEY" ]; then
    echo "Configuring Claude Code with API key..."
    cat > "$CLAUDE_SETTINGS_FILE" << EOF
{
  "env": {
    "ANTHROPIC_API_KEY": "$ANTHROPIC_API_KEY"
  }
}
EOF
    echo "✓ Claude Code configured with API key"
else
    echo "Warning: ANTHROPIC_API_KEY not set. Claude Code will prompt for authentication."
    # Create empty settings file
    echo '{}' > "$CLAUDE_SETTINGS_FILE"
fi

# Ensure proper ownership
chown devuser:devuser "$CLAUDE_SETTINGS_FILE"
chmod 600 "$CLAUDE_SETTINGS_FILE"

echo "Claude settings.json configured at: $CLAUDE_SETTINGS_FILE"