# QMD Skill for OpenClaw

QMD is now installed and configured for use with OpenClaw!

## What's Set Up

✅ **Bun** installed at `~/.bun/bin/bun`
✅ **QMD** installed globally via Bun
✅ **MCP Server** running on `http://localhost:8181/mcp` (PID: 20616)
✅ **Collections** configured:
   - `openclaw` - Main workspace files (8 documents indexed)
   - `memory` - Daily notes and long-term memory (ready for use)
✅ **Embeddings** generated for all documents (12 chunks)
✅ **Models** downloaded and cached in `~/.cache/qmd/models/`:
   - `embeddinggemma-300M-Q8_0` (~328MB)
   - `qwen3-reranker-0.6b-q8_0` (~639MB)
   - `qmd-query-expansion-1.7B-q4_k_m` (~1.28GB)

## Quick Start

In any OpenClaw session, you can now search your workspace:

```bash
# Make sure bun is in PATH
export PATH="$HOME/.bun/bin:$PATH"

# Search with full-text (fast)
qmd search "SOUL"

# Search semantically (understands meaning)
qmd vsearch "who am I"

# Hybrid search with re-ranking (best results)
qmd query "what is the soul"

# Get JSON output for agent workflows
qmd query "what did I decide" --json

# Search within specific collection
qmd search "memory" -c openclaw
```

## Usage Examples

### Before Answering Questions About Past Decisions

```bash
# Search memory for relevant context
export PATH="$HOME/.bun/bin:$PATH"
qmd query "decision about project X" -c memory --json -n 5
```

### Finding Configuration Information

```bash
# Search workspace for setup details
export PATH="$HOME/.bun/bin:$PATH"
qmd query "how to configure" -c openclaw --json -n 10
```

### Retrieving Specific Documents

```bash
# Get a document
qmd get qmd://openclaw/soul.md

# Get by docid (from search results)
qmd get "#95c467"
```

## Collection Details

### OpenClaw Collection

- **Path:** `/home/luxinterior/.openclaw/workspace`
- **Pattern:** `**/*.md`
- **Files:** 8 indexed
- **Context:** "OpenClaw workspace configuration, soul, identity, and agent behavior files"

### Memory Collection

- **Path:** `/home/luxinterior/.openclaw/workspace/memory`
- **Pattern:** `**/*.md`
- **Files:** 0 (ready for use)
- **Context:** "Daily notes and long-term memory for the OpenClaw agent"

## Management

### Check Status

```bash
export PATH="$HOME/.bun/bin:$PATH"
qmd status
```

### Update Index

```bash
# Re-index all collections
qmd update

# Regenerate embeddings
qmd embed
```

### Add New Collection

```bash
qmd collection add ~/path/to/docs --name mydocs
qmd context add qmd://mydocs "My documentation"
qmd embed
```

## MCP Server

The QMD MCP server is running as a background daemon:

- **URL:** `http://localhost:8181/mcp`
- **Health Check:** `curl http://localhost:8181/health`
- **Logs:** `~/.cache/qmd/mcp.log`

To manage:

```bash
# Stop the daemon
qmd mcp stop

# Restart the daemon
qmd mcp --http --daemon
```

## Performance

- **First search:** ~10-30 seconds (models loading)
- **Subsequent searches:** 1-3 seconds
- **Model size:** ~2.2GB total
- **Index size:** ~3.2MB

## Troubleshooting

### "command not found: qmd"

Add Bun to your PATH:

```bash
export PATH="$HOME/.bun/bin:$PATH"
```

To make this permanent, add it to `~/.bashrc`:

```bash
echo 'export PATH="$HOME/.bun/bin:$PATH"' >> ~/.bashrc
source ~/.bashrc
```

### Search Returns No Results

Check if files are indexed:

```bash
qmd ls openclaw
```

Re-index if needed:

```bash
qmd update
qmd embed
```

### Models Not Downloading

Check disk space (need ~2.2GB):

```bash
df -h ~/.cache/qmd/models/
```

## Next Steps

1. **Create memory files** - Add daily notes to `~/workspace/memory/YYYY-MM-DD.md`
2. **Re-index memory** - Run `qmd update` after adding memory files
3. **Test searches** - Try searching for different topics in your workspace

## Resources

- **QMD GitHub:** https://github.com/tobi/qmd
- **Skill Documentation:** See `SKILL.md` in this directory
- **OpenClaw Docs:** https://docs.openclaw.ai

---

**Setup completed on:** 2026-02-14
**QMD Version:** Latest from GitHub
**MCP Server:** Running (PID: 20616)
