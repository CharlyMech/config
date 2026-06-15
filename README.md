# config — CharlyMech dotfiles

macOS setup automation. Clone and run on a fresh machine to get everything configured.

## Quick start

```bash
git clone git@github.com:CharlyMech/config.git ~/Development/config
cd ~/Development/config
chmod +x install.sh scripts/*.sh macos/defaults.sh
./install.sh
```

## What gets installed

| Script | What it does |
|--------|-------------|
| `01-brew.sh` | Homebrew + all packages in `Brewfile` |
| `02-shell.sh` | Oh My Zsh + zsh-autosuggestions + zsh-syntax-highlighting + passion theme |
| `03-node.sh` | NVM + Node 14/22(default)/24 + global npm packages |
| `04-pnpm.sh` | pnpm package manager |
| `05-vscode.sh` | All VSCode extensions from `vscode/extensions.txt` |
| `06-macos.sh` | macOS system defaults (Dock, Finder, keyboard, etc.) |
| `07-flutter.sh` | Flutter SDK (stable) → `~/sdk/flutter` |
| `08-conda-envs.sh` | conda envs: `data-env` and `backend` |
| `09-kotlin.sh` | Kotlin + Gradle + kdoctor |
| `10-expo.sh` | Expo CLI + EAS CLI |
| `11-mobiai.sh` | mobiAI |
| `12-docker.sh` | Docker CLI + colima (no Docker Desktop) |
| `13-github-ssh.sh` | SSH keys for 2 GitHub accounts |

## Dotfiles symlinked

| File | Target |
|------|--------|
| `shell/.zshrc` | `~/.zshrc` |
| `git/.gitconfig` | `~/.gitconfig` |
| `git/.gitignore_global` | `~/.gitignore_global` |
| `opencode/opencode.jsonc` | `~/.config/opencode/opencode.jsonc` |
| `warp/settings.toml` | `~/.warp/settings.toml` |

## conda environments

```bash
conda activate data-env    # pandas, numpy, polars, torch, langchain, jupyter...
conda activate backend     # fastapi, uvicorn, granian, sqlalchemy, asyncpg...
```

## GitHub accounts (2)

| Account | SSH host | Key |
|---------|----------|-----|
| CharlyMech (personal) | `github.com` | `~/.ssh/id_rsa` |
| Esloogan | `esloogan` | `~/.ssh/slgn_rsa` |

Clone repos with Esloogan account:
```bash
git clone git@esloogan:esloogan/repo-name.git
```

## Manual steps (after running install.sh)

1. **Miniconda** (required for conda envs):
   ```
   https://docs.conda.io/en/latest/miniconda.html
   ```
   Then run: `bash scripts/08-conda-envs.sh`

2. **Android Studio**:
   ```
   https://developer.android.com/studio
   ```
   Then run `kdoctor` to verify KMP setup.

3. **Windsurf**:
   ```
   https://codeium.com/windsurf
   ```

4. **SSH keys → GitHub**:
   ```bash
   cat ~/.ssh/id_rsa.pub | pbcopy    # paste in github.com/settings/ssh (CharlyMech)
   cat ~/.ssh/slgn_rsa.pub | pbcopy  # paste in github.com/settings/ssh (Esloogan)
   gh auth login
   ```

5. **Test SSH**:
   ```bash
   ssh -T git@github.com    # Hi CharlyMech!
   ssh -T git@esloogan      # Hi <esloogan>!
   ```

6. **VSCode PATH** (if `code` not found):
   - Cmd+Shift+P → `Shell Command: Install 'code' command in PATH`
   - Then run: `bash scripts/05-vscode.sh`

## Claude Code skills

Custom slash commands installed to `~/.claude/commands/`:

- `/git-flow <type> <name>` — manage git-flow branches
- `/pr-review` — pre-PR checklist
- `/new-fastapi <name>` — scaffold FastAPI service
- `/new-expo <name>` — scaffold Expo app
- `/new-flutter <name>` — scaffold Flutter app
