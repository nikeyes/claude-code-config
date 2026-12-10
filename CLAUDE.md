# Claude Code Development Guidelines

## Core Principles (Priority Order)

1. **Tests Pass**: Code must work correctly
2. **Reveals Intention**: Self-documenting, readable code with clear names  
3. **No Business Logic Duplication**: Eliminate redundant business logic (code repetition OK for clarity)
4. **Fewest Elements**: Keep solutions simple

## Guidelines

### Testing
- Test behavior, not implementation
- Avoid mocks when possible
- Write simplest failing test first

### Code Quality  
- Descriptive names for everything
- One responsibility per component
- English for all code

### Duplication
- **Extract when:** Same business logic, same purpose
- **Keep separate when:** Different intent (create vs update), different contexts (frontend vs backend validation)

## Anti-Patterns
- Tests after implementation
- Complex tests  
- "Just in case" features
- Code requiring extensive comments

## Decision Framework
- What's the simplest test that could fail?
- Does this make intent clearer?
- Am I repeating business logic that should be unified?
- Can I remove anything without losing value?

## Agent Usage
- Use a sub-agent for wide, independent research whose file contents you won't need afterwards
  (a sweep across many files or repos). Do lookups you can finish in a few greps or reads yourself,
  and review or verify your own work yourself: each sub-agent re-reads context and its report has
  to be read back, so it costs more than it saves on small jobs.

## Git Operations
- When working with git operations, always run `git status` and `git branch` first to confirm the current branch, uncommitted changes, and sync state before making any assumptions about the repository state.
