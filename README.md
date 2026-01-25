# Development Template Repository

A language-agnostic template repository for consistent development workflows using devenv, opencode, openspec, git, treefmt, and GitHub Actions.

## 🚀 Quick Start

1. **Clone this template**:
   ```bash
   git clone <this-repo> your-project-name
   cd your-project-name
   ```

2. **Enter development environment**:
   ```bash
   devenv shell
   ```

3. **Start interactive setup**:
   ```bash
   task setup
   ```

4. **Follow the guided process**:
   - OpenCode will guide you through project setup
   - OpenSpec will capture your requirements and preferences
   - Your development environment will be configured automatically

## 📋 What Gets Configured?

- **Development Environment**: devenv with your chosen languages and tools
- **Code Formatting**: treefmt with language-specific formatters  
- **CI/CD Pipeline**: GitHub Actions for testing and deployment
- **Project Structure**: Source directories and initial files
- **Change Management**: OpenSpec workflows for future development

## 🛠️ Available Commands

Run `task --list` to see all available commands. Key commands include:

- `task setup` - Start interactive project setup
- `task status` - Check project status and initialization state
- `task format` - Format all code using treefmt
- `task openspec-*` - OpenSpec workflow commands

## 📚 Documentation

### Project Documentation
- `AGENTS.md` - Detailed instructions for AI agents
- `docs/plans/README.md` - Design documents and implementation plans
- `docs/plans/YYYY-MM-DD-*.md` - Date-stamped design documents and architectural decisions

### External Documentation
- [devenv documentation](https://devenv.sh/) - Development environment management
- [OpenCode documentation](https://opencode.ai/docs/) - AI coding assistant
- [OpenSpec documentation](https://openspec.dev/) - Specification-driven development
- [treefmt documentation](https://treefmt.com/) - Code formatting

## 🤝 Getting Help

1. Create a GitHub issue with "setup" in the title for automated guidance
2. Check the `AGENTS.md` file for detailed workflow instructions
3. Run `task status` to verify your setup state

## 📁 Project Structure

After setup, your project will have:

```
project-root/
├── .envrc                    # direnv configuration
├── devenv.nix               # Configured for your tech stack
├── Taskfile.yml             # Project tasks and workflows
├── opencode.json            # OpenCode configuration
├── AGENTS.md                # Agent instructions
├── docs/                    # Project documentation
│   ├── plans/               # Design documents and plans
│   │   ├── README.md        # Plans directory guide
│   │   └── YYYY-MM-DD-*.md  # Date-stamped design docs
│   └── README.md            # Main documentation (this file)
├── .project-initialized     # Setup completion marker
├── openspec/                # OpenSpec workflows and specs
├── .github/workflows/        # Configured CI/CD
└── src/                     # Your project source code
```

---

This template ensures consistent, reproducible development environments while remaining flexible enough to support any technology stack through guided, interactive setup processes.