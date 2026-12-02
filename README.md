# pwsh-config

My PowerShell setup: oh-my-posh (`amro` theme), PSReadLine with history predictions in list view, Terminal-Icons, custom colors/keybindings and a few shortcuts.

## Install

```powershell
git clone https://github.com/cayke1/pwsh-config.git $HOME\pwsh-config
cd $HOME\pwsh-config
Set-ExecutionPolicy -Scope CurrentUser RemoteSigned
.\install.ps1            # profile + deps
.\install.ps1 -Terminal  # also overwrite Windows Terminal settings
```

The installer:

- installs oh-my-posh via winget and the Meslo Nerd Font
- installs `Terminal-Icons` and updates `PSReadLine`
- replaces `$PROFILE` (PowerShell 7 and 5.1) with a one-line stub that dot-sources `profile.ps1` from this repo (old profile is backed up as `.bak-<timestamp>`)

Since the profile points at the repo, updating is just `git pull`.

## Contents

| File | What |
| --- | --- |
| `profile.ps1` | The actual profile |
| `themes/amro.omp.json` | oh-my-posh theme |
| `terminal/settings.json` | Windows Terminal settings (font, keybindings, profiles) |
| `install.ps1` | Installer |

## Shortcuts

| Command | Does |
| --- | --- |
| `gs` | `git status` |
| `gc <msg>` | `git commit -m "<msg>"` |
| `dev` | `npm run dev` |
| `F2` | toggle inline/list prediction view |
| `↑` / `↓` | history search by prefix |
| `Ctrl+W` | delete previous word |
