# dev-setup

Sets up a Windows 10 or 11 computer for development with one script. Tools that are already installed are skipped, so it is safe to run again.

## Use it on a new computer

Open PowerShell normally, not as administrator:

```powershell
cd $HOME\Downloads
irm https://raw.githubusercontent.com/TechWithTy/dev-setup/main/setup-dev-pc.ps1 -OutFile setup-dev-pc.ps1
powershell -ExecutionPolicy Bypass -File .\setup-dev-pc.ps1 -Preview
powershell -ExecutionPolicy Bypass -File .\setup-dev-pc.ps1
```

`-Preview` shows what would be installed without changing anything. The `irm` line only works while this repo is public. If it is private, download the script from GitHub in your browser instead.

## Options

| Add this | What you get |
| --- | --- |
| *(nothing)* | Git, GitHub CLI and Desktop, Node/npm, pnpm, Yarn, Bun, Deno, Python 3.12, uv, VS Code, Claude Code, Docker, WSL, 1Password, Postman and more |
| `-Android` | Android Studio and Java 17 |
| `-Databases` | PostgreSQL 17, pgAdmin, MySQL and MySQL Workbench |
| `-Languages` | Go, Rust, .NET 8 and 10, PHP, Java 11 and C++ build tools |
| `-Extensions` | VS Code extensions |
| `-Everything` | All of the above |

## Afterwards

1. Restart the computer.
2. Sign in to 1Password, then run `gh auth login`.
3. If you used `-Android`, open Android Studio once so it downloads the SDK.
4. If you used `-Databases`, set your own PostgreSQL password and finish the MySQL setup.

## Changing the list

Edit the lists at the top of `setup-dev-pc.ps1`. Find package names with `winget search <name>`.

Never put passwords, keys or tokens in this repo.
