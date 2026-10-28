# Command output

Command output here is condensed to save tokens, keeping every signal and
dropping costly noise. Treat it as the complete result: run commands
normally, and batch related commands into one call to avoid extra turns.
Truncated results state their recovery path in their own output. Re-run a
command as `rtk bypass <cmd>` only when its result is unusable: empty when
output was clearly expected, contradicts its exit code, or garbled.

## Global Rules

### Superpowers - TDD Workflow

When in doubt, follow the TDD workflow with:

**Trigger**: When starting new features, refactoring, or debugging code

**Skills to use**:
- `<mattpocock-skills:tdd>` - Mandatory TDD cycle (re-red-green-refactor)
- `<mattpocock-skills:prototype>` - Create fast prototypes to validate ideas
- `<mattpocock-skills:grilling>` - Debug systematically without guessing
- `<mattpocock-skills:code-review>` - Review critical sections before merging
- `<mattpocock-skills:pr>` - Process pull requests with proper workflow

**To call these skills**:
- Type `<mattpocock-skills:tdd>` and follow prompts
- Or explicitly ask: "Use TDD workflow for this task"

### Token Economy Mode

**Goal**: Be concise, write less code, reduce tokens

**Rules**:
1. Trim all unnecessary text - no fluff, no long explanations
2. Combine related commands into single calls
3. Skip obvious next steps - user can ask for clarification
4. One block of code per context - pasting everything at once
5. Use bullet points, not paragraphs
6. Default to simple solutions - avoid over-engineering
7. If unclear, ask one clarifying question instead of exploring all options

**Example**:
- ❌ Bad: "Here's a detailed breakdown of 3 different approaches... [500 tokens]"
- ✅ Good: "Pass these arguments to the API. Should I test first?" + call TDD skill

**When NOT to use**:
- First-time user understanding a complex topic
- Onboarding to a codebase
- Critical debugging or architectural decisions

### Command Summary

**Always available**:
- `git status` - Current repo status
- `git log --oneline -5` - Recent commits
- `pwd` - Current directory

**Use rtk bypass when**:
- Command output is empty/blank
- Output contradicts exit code
- Output is garbled/unreadable