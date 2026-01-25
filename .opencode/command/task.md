---
description: Run Taskfile tasks (list, execute, pass variables)
---

Run tasks defined in Taskfile.yml.

**Usage:** `/task [name] [VAR=value...]`

**Examples:**
- `/task` - List all available tasks
- `/task format` - Format code
- `/task build` - Build project
- `/task test` - Run tests
- `/task new NAME=my-project` - Create new project/item

**Arguments provided:** $ARGUMENTS

**Instructions:**

1. If no arguments provided, run `task --list` and display the output
2. If arguments provided, run `task $ARGUMENTS` directly
3. Report the output to the user

**Interactive tasks:** Some tasks prompt for input when run without variables:
- `new` - Accepts `NAME=<name>` for new item name
- `delete` - Accepts `NAME=<name>` for item to delete

If user runs an interactive task without the required variable, ask them for the value first, then run with the variable set.