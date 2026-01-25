# AGENTS.md

This is a language-agnostic template repository that enables consistent development workflows using devenv, opencode, openspec, git, treefmt, and GitHub Actions. The Taskfile is the single source of truth for all project actions.

## MANDATORY: Load Project Skills First

**Before doing ANYTHING else in this project, run:**

```
find_skills
```

Then load the essential project skills:

```
use_skill taskfile
use_skill devenv
use_skill git-workflow
```

These skills contain critical information about:
- Available tasks and how to run them (`taskfile`)
- Development environment management (`devenv`)
- Git workflows and repository management (`git-workflow`)

**Do not skip this step.** The skills contain detailed documentation about each tool and workflow.

---

## Repository Philosophy

This template uses **opencode** and **openspec** to guide users through an interactive project setup process. The goal is to create a consistent, reproducible development environment that can be customized for any tech stack while maintaining standardized workflows.

## Core Workflow

### 1. Project Initialization Phase
When this template is deployed to a new repository, agents should guide users through:

1. **Detect Initialization Status**: Check if `.project-initialized` exists
2. **OpenSpec-Guided Setup**: Use openspec workflows to capture:
   - Project type and goals
   - Technology stack and languages
   - Development preferences and standards
   - Deployment requirements
3. **Dynamic Configuration**: Update devenv.nix, Taskfile.yml, and GitHub Actions based on user responses
4. **Tool Configuration**: Set up treefmt formatters for detected languages
5. **Mark Complete**: Create `.project-initialized` marker file

### 2. Development Phase
Once initialized, all work follows this pattern:

1. **Taskfile Authority**: Always check `Taskfile.yml` before creating new commands
2. **OpenSpec Changes**: Use OpenSpec workflows for all non-trivial changes
3. **treefmt Formatting**: Use `task format` for all code formatting
4. **CI/CD Integration**: GitHub Actions automatically validates and deploys

## Agent Guidelines

### Setup Agents
- **Load Skills First**: Always load relevant skills before starting work
- **Use OpenSpec**: Never configure projects directly - always use openspec workflows
- **Interactive Guidance**: Use opencode to guide users through decisions
- **Configuration Updates**: Update devenv.nix, Taskfile.yml, and GitHub Actions based on user responses
- **Validation**: Ensure all tools are properly configured before marking project as initialized

### Development Agents
- **Load Skills First**: Always load `taskfile`, `devenv`, and `git-workflow` skills
- **Taskfile Authority**: Check `task --list` before suggesting custom commands
- **Use Available Skills**: Refer to loaded skills for detailed workflow information
- **OpenSpec for Changes**: Use OpenSpec for any changes that affect multiple files or project structure
- **treefmt Always**: Format code with `task format` before commits
- **CI Awareness**: Consider GitHub Actions workflows when making changes

### All Agents
- **Mandatory Skill Loading**: Skills provide the authoritative documentation for project workflows
- **Language Detection**: Dynamically adapt based on configured languages
- **Documentation**: Keep this AGENTS.md file updated with any workflow changes
- **Standards Compliance**: Maintain consistent patterns across all interactions
- **Slash Command Integration**: Use `/task` and `/processes` commands when available

## Key Commands

### Setup Commands
```bash
task setup              # Start interactive project setup
task reconfigure         # Reconfigure existing project
devenv shell            # Enter development environment
```

### Development Commands
```bash
task format             # Format all code using treefmt
task --list            # See all available tasks
treefmt                # Direct treefmt execution
```

### OpenSpec Commands
```bash
task openspec-proposal  # Create change proposal
task openspec-apply    # Apply approved changes
task openspec-archive   # Archive completed changes
```

### OpenCode Slash Commands (when available)
```bash
/task                  # Run Taskfile tasks
/task --list           # List available tasks
/task format           # Format code
/processes status      # Show process status
/processes logs <name> # Show process logs
```

## Language-Specific Configuration

### Dynamic devenv Configuration
The `devenv.nix` file should be updated based on project setup:

```nix
# Example: JavaScript project
languages.javascript = {
  enable = true;
  package = pkgs.nodejs_latest;
}

# Example: Python project
languages.python = {
  enable = true;
  version = "3.11";
}

# Example: Go project
languages.go = {
  enable = true;
}
```

### Treefmt Formatters
Configure formatters based on detected languages:

```nix
treefmt.config.settings.formatter = {
  # Nix files
  nixfmt = {
    command = "${pkgs.nixfmt}/bin/nixfmt";
    includes = ["*.nix"];
  };
  
  # JavaScript/TypeScript
  prettier = {
    command = "${pkgs.nodePackages.prettier}/bin/prettier";
    includes = ["*.js", "*.ts", "*.json", "*.md"];
  };
  
  # Add more formatters as needed
};
```

### GitHub Actions Configuration
Update workflows based on project needs:

```yaml
# Example matrix for multiple languages
strategy:
  matrix:
    os: [ubuntu-latest, macos-latest]
    node-version: [18, 20]  # For JavaScript projects
```

## Integration Patterns

### OpenCode + OpenSpec Workflow
1. **Proposal Creation**: `/openspec:proposal` or `task openspec-proposal`
2. **Review and Refine**: Edit generated proposal and tasks
3. **Implementation**: `/openspec:apply` or `task openspec-apply`
4. **Archive Changes**: `/openspec:archive` or `task openspec-archive`

### Git Workflow Integration
- Use OpenSpec proposals for all feature work
- Commit messages should reference OpenSpec change IDs
- Format code with treefmt before every commit
- GitHub Actions validate formatting and tests

### CI/CD Pipeline
- Format checking with treefmt on every push
- Linting based on detected languages
- Testing framework integration
- Deployment configurations based on project type

## File Structure After Setup

```
project-root/
├── .envrc                    # direnv configuration
├── devenv.nix               # Configured for project stack
├── devenv.yaml              # devenv inputs
├── Taskfile.yml             # Enhanced with project-specific tasks
├── opencode.json            # OpenCode configuration
├── AGENTS.md                # This file
├── .project-initialized     # Setup completion marker
├── treefmt.toml            # Project formatters
├── .github/
│   └── workflows/           # Configured CI/CD
├── .opencode/              # OpenCode skills and commands
│   ├── skills/             # Project-specific skills
│   └── commands/           # Slash command definitions
├── openspec/               # OpenSpec workflows
│   ├── specs/              # Current specifications
│   ├── changes/            # Change proposals
│   └── project.md          # Project context
└── src/                    # Project source (created during setup)
```

## Standard Operating Procedures

### For New Projects
1. Clone this template
2. Run `task setup` with opencode guidance
3. Configure project via OpenSpec workflows
4. Begin development using configured environment

### For Existing Projects
1. Add this template's structure
2. Run `task reconfigure` to adapt settings
3. Migrate existing workflows to Taskfile
4. Integrate OpenSpec for change management

### For Language Changes
1. Use OpenSpec to propose language changes
2. Update devenv.nix with new languages
3. Configure treefmt formatters
4. Update GitHub Actions accordingly

## Agent Behavior Expectations

### Initialization Sequence
When entering an uninitialized project:
1. Check for `.project-initialized` file
2. If missing, suggest running `task setup`
3. Use opencode + openspec for guided configuration
4. Verify all tools work before completion

### Code Formatting Rules
- Always run `task format` before commits
- Configure treefmt for all file types in project
- Use prettier for web technologies
- Use language-specific formatters when available

### Change Management
- Small changes: Direct commits with `task format`
- Medium changes: Consider OpenSpec proposals
- Large changes: Always use OpenSpec workflows
- All changes: Include formatting and validation

## Testing and Validation

Agents should verify setup by:
1. Running `devenv shell` to ensure environment loads
2. Executing `task format` to verify treefmt works
3. Testing GitHub Actions workflows
4. Validating language-specific tools function correctly

This template ensures consistent, reproducible development environments while remaining flexible enough to support any technology stack through guided, interactive setup processes.