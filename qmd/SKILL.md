# QMD - Query Markup Documents

**Purpose:** Local search engine for markdown documents, notes, and knowledge bases.

## What This Skill Does

Provides intelligent search across all your markdown files using a hybrid approach:
- **BM25** full-text search (fast keyword matching)
- **Vector** semantic search (understands meaning)
- **LLM re-ranking** (best quality results)

All models run locally — no data leaves your machine.

## Installation

This skill requires the `qmd` CLI tool to be installed globally via Bun.

### Prerequisites

```bash
# Install Bun (if not already installed)
curl -fsSL https://bun.sh/install | bash

# Add to PATH (if not already)
export PATH="$HOME/.bun/bin:$PATH"
```

### Install QMD

```bash
bun install -g https://github.com/tobi/qmd
```

### Initial Setup

The OpenClaw workspace is already configured with two collections:
- **openclaw** - Main workspace files (SOUL.md, IDENTITY.md, etc.)
- **memory** - Daily notes and long-term memory

The first time you run a search, QMD will download ~2GB of models automatically:
- `embeddinggemma-300M-Q8_0` (~300MB) - Vector embeddings
- `qwen3-reranker-0.6b-q8_0` (~640MB) - Re-ranking
- `qmd-query-expansion-1.7B-q4_k_m` (~1.1GB) - Query expansion

Models are cached in `~/.cache/qmd/models/`.

## Usage

### Basic Search

```bash
# Full-text search (fast, keyword-based)
qmd search "authentication"

# Semantic search (understands meaning)
qmd vsearch "how to deploy"

# Hybrid search with re-ranking (best quality)
qmd query "user authentication"
```

### Collection Filtering

```bash
# Search within specific collection
qmd search "SOUL" -c openclaw
qmd query "memory" -c memory
```

### Output Formats

```bash
# JSON output (for agent workflows)
qmd search "SOUL" --json

# File list with scores
qmd query "what is the soul" --files

# Markdown format
qmd search "error handling" --md
```

### Retrieving Documents

```bash
# Get a specific document
qmd get qmd://openclaw/soul.md

# Get document by docid (from search results)
qmd get "#95c467"

# Get with line range
qmd get qmd://openclaw/soul.md:1 -l 10
```

### Index Management

```bash
# Check status
qmd status

# Re-index all collections
qmd update

# Regenerate embeddings
qmd embed -f

# Clean up cache
qmd cleanup
```

## Integration with OpenClaw

### Using via Shell Commands

OpenClaw can use QMD directly through shell commands:

```bash
# In an OpenClaw session:
export PATH="$HOME/.bun/bin:$PATH"
qmd query "what did I decide about X" --json
```

### Best Practices

1. **Use `qmd query` for most searches** - It combines all three search methods for best results
2. **Use `--json` or `--files` for agent workflows** - Structured output is easier to parse
3. **Add context to collections** - Helps QMD understand what different files are for
4. **Keep embeddings updated** - Run `qmd embed` after adding new markdown files

### Example: Search Memory Before Answering

When a user asks about prior decisions or context:

```bash
# Search memory for relevant context
qmd query "decision about X project" -c memory --json -n 5

# Search workspace for configuration
qmd query "how to handle Y" -c openclaw --json -n 5
```

## Collection Management

### Add a New Collection

```bash
# Add collection for project docs
qmd collection add ~/projects/my-project --name myproject

# Add context
qmd context add qmd://myproject "My project documentation"

# Generate embeddings
qmd embed
```

### List Collections

```bash
qmd collection list
```

## Troubleshooting

### Models Not Downloading

Check internet connection and disk space (need ~2GB free):
```bash
ls -lh ~/.cache/qmd/models/
```

### Search Returns No Results

1. Check if files are indexed:
   ```bash
   qmd ls openclaw
   ```

2. Re-index if needed:
   ```bash
   qmd update
   qmd embed
   ```

3. Verify the search query matches document content

### Slow First Search

The first search after installation will be slower because QMD needs to:
1. Load models into memory
2. Generate embeddings for documents
3. Perform query expansion

Subsequent searches are much faster.

## MCP Server (Optional)

QMD includes an MCP server for tighter integration with Claude Desktop and other MCP clients:

```bash
# Start MCP server (stdio)
qmd mcp

# Start HTTP server (port 8181)
qmd mcp --http

# Start as background daemon
qmd mcp --http --daemon

# Stop daemon
qmd mcp stop
```

The HTTP server exposes:
- `POST /mcp` - MCP Streamable HTTP endpoint
- `GET /health` - Liveness check

## Performance Notes

- **First search**: ~10-30 seconds (model loading + embeddings)
- **Subsequent searches**: 1-3 seconds
- **Model size**: ~2GB total
- **Index size**: Grows with content

## See Also

- QMD GitHub: https://github.com/tobi/qmd
- OpenClaw workspace: `/home/luxinterior/.openclaw/workspace`
- QMD cache: `~/.cache/qmd/`
- QMD index: `~/.cache/qmd/index.sqlite`
