# git-flow

Create and manage git-flow branches.

## Usage
`/git-flow <type> <name>` where type = feature | release | hotfix | bugfix

## Steps

1. Ensure we are on `develop` branch and it is up to date
2. Run `git flow <type> start <name>`
3. Confirm branch created and switched to it
4. Print next steps for finishing the branch

## Rules
- feature branches: from develop, merge back to develop
- release branches: from develop, merge to main + develop, tag
- hotfix branches: from main, merge to main + develop, tag
- Always pull latest before starting
