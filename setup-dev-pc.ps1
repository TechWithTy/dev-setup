# setup-dev-pc.ps1
# Reinstalls the developer tools from my main PC (December 2026)
# on another Windows 10/11 computer. Contains no passwords, keys or tokens.
#
# Run in a normal PowerShell window (not as administrator):
#   powershell -ExecutionPolicy Bypass -File .\setup-dev-pc.ps1 -Preview
#   powershell -ExecutionPolicy Bypass -File .\setup-dev-pc.ps1
#
# Add any of these for the bigger groups, or -Everything for all of them:
#   -Android     Android Studio, Java 17
#   -Databases   PostgreSQL 17, pgAdmin, MySQL, MySQL Workbench
#   -Languages   Go, Rust, .NET 8 and 10, PHP, Java 11, C++ build tools
#   -Extensions  VS Code extensions
#
# Safe to run again: tools that are already there are skipped.

param(
    [switch]$Android,
    [switch]$Databases,
    [switch]$Languages,
    [switch]$Extensions,
    [switch]$Everything,
    [switch]$Preview
)

if ($Everything) { $Android = $Databases = $Languages = $Extensions = $true }

# ---------- What to install. Edit these lists to suit. ----------
# Format: 'winget id' = 'command that proves it is already installed' ('' = none)

$core = [ordered]@{
    'Git.Git'                    = 'git'
    'GitHub.cli'                 = 'gh'
    'GitHub.GitHubDesktop'       = ''
    'OpenJS.NodeJS.LTS'          = 'node'      # includes npm
    'Oven-sh.Bun'                = 'bun'
    'DenoLand.Deno'              = 'deno'
    'Python.Python.3.12'         = ''
    'Microsoft.VisualStudioCode' = 'code'
    'Google.Antigravity'         = ''
    'Anthropic.ClaudeCode'       = 'claude'
    'AgileBits.1Password'        = ''
    'AgileBits.1Password.CLI'    = 'op'
    'infisical.infisical'        = 'infisical'
    'Microsoft.WSL'              = ''
    'Docker.DockerDesktop'       = 'docker'
    'Kubernetes.kubectl'         = 'kubectl'
    'Heroku.HerokuCLI'           = 'heroku'
    'Postman.Postman'            = ''
    'Microsoft.PowerToys'        = ''
}

$androidPkgs = [ordered]@{
    'EclipseAdoptium.Temurin.17.JDK' = ''
    'Google.AndroidStudio'           = ''
}

$databasePkgs = [ordered]@{
    'PostgreSQL.PostgreSQL.17' = ''
    'PostgreSQL.pgAdmin'       = ''
    'Oracle.MySQL'             = ''
    'Oracle.MySQLWorkbench'    = ''
}

$languagePkgs = [ordered]@{
    'GoLang.Go'                              = 'go'
    'Microsoft.VisualStudio.2022.BuildTools' = ''
    'Rustlang.Rustup'                        = 'rustup'
    'Microsoft.DotNet.SDK.8'                 = ''
    'Microsoft.DotNet.SDK.10'                = ''
    'PHP.PHP.8.3'                            = 'php'
    'EclipseAdoptium.Temurin.11.JDK'         = ''
}

# Scoop name = command
$scoopApps = [ordered]@{
    '7zip' = '7z'; 'act' = 'act'; 'jq' = 'jq'; 'pnpm' = 'pnpm'; 'ripgrep' = 'rg'
    'trivy' = 'trivy'; 'uv' = 'uv'; 'stripe' = 'stripe'; 'supabase' = 'supabase'
}

# npm package = command
$npmTools = [ordered]@{
    '@biomejs/biome' = 'biome'; '@openai/codex' = 'codex'; 'lighthouse' = 'lighthouse'
    'npm-check-updates' = 'ncu'; 'vercel' = 'vercel'; 'yarn' = 'yarn'
}

$vscodeExtensions = @(
    'aaron-bond.better-comments'
    'aminer.codegeex'
    'blackboxapp.blackbox'
    'blackboxapp.blackboxagent'
    'blanu.vscode-styled-jsx'
    'bradlc.vscode-tailwindcss'
    'burkeholland.simple-react-snippets'
    'charliermarsh.ruff'
    'christian-kohler.path-intellisense'
    'clarkio.twitch-highlighter'
    'continue.continue'
    'cschlosser.doxdocgen'
    'cstrap.python-snippets'
    'cucumberopen.cucumber-official'
    'danielpinto8zz6.c-cpp-compile-run'
    'dbaeumer.vscode-eslint'
    'denoland.vscode-deno'
    'docker.docker'
    'dsznajder.es7-react-js-snippets'
    'eamodio.gitlens'
    'ecmel.vscode-html-css'
    'equimper.react-native-react-redux'
    'equinusocio.vsc-material-theme'
    'equinusocio.vsc-material-theme-icons'
    'esbenp.prettier-vscode'
    'file-icons.file-icons'
    'firefox-devtools.vscode-firefox-debug'
    'formulahendry.code-runner'
    'github.copilot-chat'
    'github.vscode-github-actions'
    'gitpod.gitpod-desktop'
    'ionutvmi.path-autocomplete'
    'jeff-hykin.better-cpp-syntax'
    'jundat95.react-native-snippet'
    'kevinrose.vsc-python-indent'
    'locofy.locofy-vs-code-extension'
    'm4adan.react-native-tailwind'
    'marlinfirmware.auto-build'
    'mechatroner.rainbow-csv'
    'mgmcdermott.vscode-language-babel'
    'mintlify.document'
    'ms-azuretools.vscode-containers'
    'ms-azuretools.vscode-docker'
    'ms-dotnettools.csdevkit'
    'ms-dotnettools.csharp'
    'ms-dotnettools.vscode-dotnet-runtime'
    'ms-dotnettools.vscodeintellicode-csharp'
    'ms-playwright.playwright'
    'ms-pyright.pyright'
    'ms-python.debugpy'
    'ms-python.python'
    'ms-python.vscode-pylance'
    'ms-python.vscode-python-envs'
    'ms-toolsai.jupyter'
    'ms-toolsai.jupyter-keymap'
    'ms-toolsai.jupyter-renderers'
    'ms-toolsai.vscode-jupyter-cell-tags'
    'ms-toolsai.vscode-jupyter-slideshow'
    'ms-vscode-remote.remote-containers'
    'ms-vscode-remote.remote-ssh'
    'ms-vscode-remote.remote-ssh-edit'
    'ms-vscode-remote.remote-wsl'
    'ms-vscode.cmake-tools'
    'ms-vscode.cpp-devtools'
    'ms-vscode.cpptools'
    'ms-vscode.cpptools-extension-pack'
    'ms-vscode.cpptools-themes'
    'ms-vscode.makefile-tools'
    'ms-vscode.remote-explorer'
    'ms-vsliveshare.vsliveshare'
    'msjsdiag.vscode-react-native'
    'oderwat.indent-rainbow'
    'ofhumanbondage.react-proptypes-intellisense'
    'pkief.material-icon-theme'
    'platformio.platformio-ide'
    'pmneo.tsimporter'
    'pranaygp.vscode-css-peek'
    'prisma.prisma'
    'rangav.vscode-thunder-client'
    'redhat.java'
    'redhat.vscode-xml'
    'robbowen.synthwave-vscode'
    'saoudrizwan.claude-dev'
    'steoates.autoimport'
    'thekalinga.bootstrap4-vscode'
    'twxs.cmake'
    'vincaslt.highlight-matching-tag'
    'visualstudioexptteam.intellicode-api-usage-examples'
    'visualstudioexptteam.vscodeintellicode'
    'vscjava.vscode-gradle'
    'vscjava.vscode-java-debug'
    'vscjava.vscode-java-dependency'
    'vscjava.vscode-java-pack'
    'vscjava.vscode-java-test'
    'vscjava.vscode-maven'
    'yoavbls.pretty-ts-errors'
    'zignd.html-css-class-completion'
)

# ---------- Helpers ----------
$script:done = @()
$script:skipped = @()
$script:failed = @()

function Test-Tool([string]$name) {
    if (-not $name) { return $false }
    return [bool](Get-Command $name -ErrorAction SilentlyContinue)
}

function Update-SessionPath {
    # Picks up tools installed a moment ago without opening a new window.
    $parts = @($env:Path)
    $parts += [Environment]::GetEnvironmentVariable('Path', 'Machine')
    $parts += [Environment]::GetEnvironmentVariable('Path', 'User')
    $env:Path = ($parts | Where-Object { $_ }) -join [IO.Path]::PathSeparator
}

function Install-One([string]$label, [string]$command, [scriptblock]$isInstalled, [scriptblock]$install) {
    if ((Test-Tool $command) -or (& $isInstalled)) {
        Write-Host "Already there:  $label"
        $script:skipped += $label
        return
    }
    if ($Preview) {
        Write-Host "Would install:  $label" -ForegroundColor Yellow
        return
    }
    Write-Host "Installing:     $label" -ForegroundColor Cyan
    $global:LASTEXITCODE = 0
    & $install | Out-Host
    if ($LASTEXITCODE -eq 0) { $script:done += $label } else { $script:failed += $label }
}

# ---------- winget ----------
if (-not (Test-Tool 'winget')) {
    Write-Host 'winget is missing. Install "App Installer" from the Microsoft Store, then run this again.' -ForegroundColor Red
    exit 1
}

$groups = @($core)
if ($Android)   { $groups += $androidPkgs }
if ($Databases) { $groups += $databasePkgs }
if ($Languages) { $groups += $languagePkgs }

foreach ($group in $groups) {
    foreach ($id in $group.Keys) {
        Install-One $id $group[$id] {
            winget list --id $id --exact --accept-source-agreements | Out-Null
            $LASTEXITCODE -eq 0
        } {
            $wingetArgs = @('install', '--id', $id, '--exact', '--source', 'winget',
                '--accept-source-agreements', '--accept-package-agreements')
            if ($id -eq 'Microsoft.VisualStudio.2022.BuildTools') {
                $wingetArgs += @('--override', '--passive --wait --add Microsoft.VisualStudio.Workload.VCTools --includeRecommended')
            }
            winget @wingetArgs
        }
    }
}
if (-not $Preview) { Update-SessionPath }

# ---------- Scoop ----------
if (-not (Test-Tool 'scoop')) {
    if ($Preview) {
        Write-Host 'Would install:  scoop' -ForegroundColor Yellow
    } else {
        Write-Host 'Installing:     scoop' -ForegroundColor Cyan
        try { Invoke-RestMethod -Uri 'https://get.scoop.sh' | Invoke-Expression } catch { Write-Host $_ -ForegroundColor Red }
        Update-SessionPath
    }
}
if ((Test-Tool 'scoop') -and -not $Preview) {
    scoop bucket add stripe https://github.com/stripe/scoop-stripe-cli.git | Out-Null
    scoop bucket add supabase https://github.com/supabase/scoop-bucket.git | Out-Null
}
foreach ($app in $scoopApps.Keys) {
    Install-One "$app (scoop)" $scoopApps[$app] { $false } {
        if (Test-Tool 'scoop') { scoop install $app }
        # Scoop does not reliably report errors, so check for the command itself.
        Update-SessionPath
        if (Test-Tool $scoopApps[$app]) { $global:LASTEXITCODE = 0 } else { $global:LASTEXITCODE = 1 }
    }
}

# ---------- npm global tools ----------
foreach ($pkg in $npmTools.Keys) {
    Install-One "$pkg (npm)" $npmTools[$pkg] { $false } {
        if (Test-Tool 'npm') { npm install --global $pkg } else { $global:LASTEXITCODE = 1 }
    }
}

# ---------- VS Code extensions ----------
if ($Extensions) {
    $have = @()
    if (Test-Tool 'code') { $have = @(code --list-extensions) }
    foreach ($ext in $vscodeExtensions) {
        Install-One "$ext (VS Code)" '' { $have -contains $ext } {
            if (Test-Tool 'code') { code --install-extension $ext } else { $global:LASTEXITCODE = 1 }
        }
    }
}

# ---------- Summary ----------
Write-Host ''
if ($Preview) {
    Write-Host 'Preview finished. Nothing was installed.' -ForegroundColor Green
    exit 0
}
Write-Host "Installed: $($done.Count)   Already there: $($skipped.Count)   Failed: $($failed.Count)"
if ($failed.Count -gt 0) {
    Write-Host 'These failed. Restart the computer and run the script again:' -ForegroundColor Red
    $failed | ForEach-Object { Write-Host "  $_" }
}
Write-Host ''
Write-Host 'Next:'
Write-Host '  - Restart the computer (Docker and WSL need it).'
Write-Host '  - Sign in to 1Password, then run: gh auth login'
if ($Android)   { Write-Host '  - Open Android Studio once so it downloads the Android SDK.' }
if ($Databases) { Write-Host '  - Set your own PostgreSQL password, and finish MySQL setup with MySQL Configurator.' }
if ($failed.Count -gt 0) { exit 1 }
