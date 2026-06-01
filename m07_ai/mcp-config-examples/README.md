# MCP config examples

Two sample servers are useful in lesson 7.4 and 7.6:

- **dart-mcp-server** — official MCP server from the Dart team. Exposes
  `analyze`, `refactor`, `pub`, `run`, `hot_reload`, `run_tests`, etc.
  Install with `dart pub global activate dart_mcp_server` (or refer to
  the official docs on docs.flutter.dev).
- **adb-mcp** — wraps `adb` so the agent can `install` an APK, capture
  a `screenshot`, or `logcat`. Several community implementations exist
  on GitHub.

## Claude Desktop

See [`claude-desktop.json`](claude-desktop.json). Merge the
`mcpServers` block into your existing config file:

- macOS: `~/Library/Application Support/Claude/claude_desktop_config.json`
- Windows: `%APPDATA%\Claude\claude_desktop_config.json`

After saving, restart Claude Desktop.

## Claude Code (CLI)

```bash
claude mcp add dart-mcp-server dart mcp-server --force-roots-fallback
```

## Cursor

Cursor reads `~/.cursor/mcp.json` (global) or `.cursor/mcp.json`
(per-project). The schema is the same `mcpServers` map — copy the same
JSON block.

## Verifying

In any of the clients ask "list MCP tools" or click the MCP indicator.
You should see entries like `dart-mcp-server:analyze` or
`adb-mcp:install`.
