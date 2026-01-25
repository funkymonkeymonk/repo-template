---
description: Manage project processes (status, start, stop, restart, logs, config)
---

Process management command for background services and development servers.

**Usage:** `/processes <subcommand> [args]`

**Subcommands:**
- `status` - Show all processes with their current state
- `start [name]` - Start all processes or a specific one
- `stop [name]` - Stop all processes or a specific one  
- `restart [name]` - Restart all processes or a specific one
- `logs <name> [lines]` - Show recent logs for a process (default: 50 lines)
- `config` - Show current configuration and environment

**Environment:**
- `OPENCODE_ACTIVE_PORT`: $OPENCODE_ACTIVE_PORT
- `OPENCODE_SESSION_NAME`: $OPENCODE_SESSION_NAME

**Arguments provided:** $ARGUMENTS

**Instructions:**

Execute the appropriate action based on the subcommand. Use the available process management tools to interact with processes.

For `config` subcommand, show:
1. Current env var settings for process management
2. Available process configuration files
3. Project-specific process settings

If OPENCODE_ACTIVE_PORT is not set, inform the user that no active process session is running and suggest starting one first.

**Basic Implementation:**
- For simple status: Use `ps aux | grep -E "(node|python|go)"` or similar
- For logs: Check standard log locations or use `journalctl` if applicable
- For start/stop: Use appropriate service commands or process managers