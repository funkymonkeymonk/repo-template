# Documentation Plans

This directory contains design documents, implementation plans, and architectural decisions for the repo-template project.

## Structure

- **Design Documents**: Date-stamped documents (YYYY-MM-DD-description.md) that capture major design decisions and architectural plans
- **Implementation Plans**: Detailed step-by-step plans for complex features
- **Architectural Decisions**: Records of significant technical decisions and their rationale

## Naming Convention

Files follow the pattern: `YYYY-MM-DD-descriptive-name.md`

## Purpose

These documents serve as:
- **Historical Record**: Why decisions were made and what alternatives were considered
- **Implementation Guidance**: Detailed plans for complex multi-file changes
- **Agent Context**: Rich context for AI agents working on the project
- **Team Alignment**: Shared understanding of project direction and architecture

## Usage

- Before implementing major features, create a design document
- Reference existing documents when making related changes
- Update documents when plans evolve during implementation
- Use these as context sources for OpenSpec proposals

## Design Documents Index

### 2026-01-24 Documentation Enhancements
- `2026-01-24-documentation-structure-design.md` - Documentation structure improvements
- `2026-01-24-taskfile-namespace-design.md` - Taskfile namespace architecture
- `2026-01-24-taskfile-usage-guide.md` - Comprehensive usage guide and examples

### Key Improvements Implemented

#### Documentation Structure
- ✅ `docs/plans/` directory for design decisions
- ✅ `ExampleFlow.md` with conversation patterns  
- ✅ `ExamplePrompt.md` with agent process breakdowns
- ✅ Enhanced AGENTS.md with skill loading instructions

#### Taskfile Enhancements
- ✅ Namespace organization (`project:*`, `dev:*`, `openspec:*`, `agent:*`, `help:*`)
- ✅ Global variables system with environment integration
- ✅ FZF integration for interactive selections
- ✅ Agent session management with persistent state
- ✅ Comprehensive help system with examples
- ✅ Full backward compatibility with original task names

#### Integration Points
- ✅ Cross-references between all documentation
- ✅ Skill integration with `project:taskfile` skill
- ✅ Example patterns and conversation flows
- ✅ Design decision tracking and rationale

## Current Documentation

See the main project documentation:
- `../README.md` - Project overview and quick start
- `../AGENTS.md` - Agent guidelines and workflows  
- `ExampleFlow.md` - Conversation patterns and examples
- `ExamplePrompt.md` - Detailed agent process breakdowns

### Quick Reference
```bash
task --list              # Show all tasks
task help                 # Show help system
task project:setup        # Initialize project
task agent:start           # Start agent session
```

See the comprehensive usage guide for detailed examples and advanced features.