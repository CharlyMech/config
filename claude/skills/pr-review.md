# pr-review

Review the current branch diff for issues before opening a PR.

## Checklist

1. Run `git diff main...HEAD` (or develop...HEAD)
2. Check for:
   - [ ] No console.log / print debug statements left
   - [ ] No hardcoded secrets, API keys, IPs
   - [ ] No TODO/FIXME left unresolved
   - [ ] Tests added or updated for changed logic
   - [ ] Types/interfaces updated if models changed
   - [ ] No unused imports
   - [ ] Error handling present at boundaries
3. Summarize changes in 3 bullets for the PR description
4. Suggest PR title following conventional commits format
