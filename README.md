# AI Container

A Docker-based development environment pre-configured with AI coding assistants and essential developer tools.

![AI Container Tools](assets/infographic.png)

## Overview

AI Container provides a fully-equipped, containerized workspace for AI-assisted development. It bundles Claude Code and OpenAI Codex CLI tools with a complete development environment, allowing you to spin up a ready-to-use AI coding environment in seconds.

## Features

- **Dual AI Assistants** - Claude Code and OpenAI Codex ready to use
- **Modern Runtime** - Node.js 20 LTS with npm
- **Developer Tools** - Git, GitHub CLI, Python 3, build tools
- **Enhanced Shell** - Zsh with Oh My Zsh, fzf fuzzy finder
- **Security First** - Non-root user with sudo, API keys injected at runtime
- **Persistent History** - Command history preserved across sessions

## Tools Included

| Category | Tool | Version |
|----------|------|---------|
| **AI CLI** | Claude Code | 2.0.69 |
| **AI CLI** | OpenAI Codex | 0.72.0 |
| **Runtime** | Node.js | 20.x LTS |
| **Runtime** | Python | 3.x |
| **VCS** | Git | Latest |
| **VCS** | GitHub CLI | Latest |
| **VCS** | git-delta | 0.18.2 |
| **Shell** | Zsh + Oh My Zsh | Latest |
| **Utils** | fzf, jq, curl, wget | Latest |

## Quick Start

### Prerequisites

- Docker and Docker Compose installed
- Anthropic API key (for Claude Code)
- OpenAI API key (for Codex) - optional

### 1. Set Environment Variables

```bash
export ANTHROPIC_API_KEY=your_anthropic_key
export OPENAI_API_KEY=your_openai_key  # optional
```

Or create a `.envrc` file:

```bash
export ANTHROPIC_API_KEY=sk-ant-...
export OPENAI_API_KEY=sk-...
```

### 2. Build and Run

```bash
docker compose up -d
```

### 3. Enter the Container

```bash
docker compose exec ai-container zsh
```

### 4. Start Coding with AI

```bash
# Use Claude Code
claude

# Use OpenAI Codex
codex
```

## Usage

### Development Commands

```bash
# Build the container
docker build -t ai-container .

# Run with docker-compose
docker compose up -d

# Enter the container
docker compose exec ai-container zsh

# Stop the container
docker compose down

# Rebuild and run
docker compose up --build -d

# View logs
docker compose logs -f
```

### Verify Installation

Run the test script inside the container:

```bash
./test-packages.sh
```

### Test Authentication

Verify API keys are configured:

```bash
./test-auth.sh
```

## Architecture

```
Host Machine
    |
    +-- docker-compose.yml
    |       |
    |       +-- Mounts current directory to /workspace
    |       +-- Passes API keys as environment variables
    |       +-- Runs configure-claude.sh on startup
    |
    +-- Container (ai-container)
            |
            +-- /workspace (your code)
            +-- Claude Code CLI (claude)
            +-- OpenAI Codex CLI (codex)
            +-- Development tools
```

## Project Structure

```
ai-container/
├── Dockerfile              # Container image definition
├── docker-compose.yml      # Docker Compose orchestration
├── README.md               # This file
├── CLAUDE.md               # Claude Code project instructions
├── .envrc                  # Environment variables (git-ignored)
├── .gitignore              # Git ignore rules
├── configure-claude.sh     # API key configuration script
├── test-packages.sh        # Package verification script
├── test-auth.sh            # Authentication test script
└── assets/
    └── infographic.png     # Tools infographic
```

## Configuration

### Claude Code Settings

Claude Code settings are automatically configured via `configure-claude.sh` which runs on container startup. The script reads `ANTHROPIC_API_KEY` from the environment and writes it to `~/.claude/settings.json`.

### Custom Configuration

Mount additional config files via docker-compose.yml:

```yaml
volumes:
  - ./my-config:/home/devuser/.config
```

## Security

- Container runs as non-root `devuser` with sudo access
- API keys are injected at runtime, never baked into the image
- Sensitive files (`.env`, credentials) are git-ignored
- Network tools available for debugging but container is not privileged

## Troubleshooting

### Claude Code not authenticating

1. Verify API key is set: `echo $ANTHROPIC_API_KEY`
2. Re-run configure script: `./configure-claude.sh`
3. Check settings: `cat ~/.claude/settings.json`

### Permission errors

The container runs as `devuser`. If you encounter permission issues with mounted volumes:

```bash
sudo chown -R $(id -u):$(id -g) /workspace
```

### Node.js memory issues

Increase Node.js heap size:

```bash
export NODE_OPTIONS="--max-old-space-size=4096"
```

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Submit a pull request

## License

MIT License - See LICENSE file for details.

## Resources

- [Claude Code Documentation](https://docs.anthropic.com/claude-code)
- [OpenAI Codex Documentation](https://platform.openai.com/docs/guides/code)
- [Docker Documentation](https://docs.docker.com/)

---

**Built with AI assistance**
