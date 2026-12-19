if status is-interactive
    # Commands to run in interactive sessions can go here
end

set -g fish_greeting

# Sources
test -f ~/.config/fish/aliases; and source ~/.config/fish/aliases
test -f ~/.config/fish/backup_files.fish; and source ~/.config/fish/backup_files.fish

type -q starship; and starship init fish | source

# PATH Configuration
fish_add_path $HOME/.local/bin

# Aliases & Abbreviations
alias backup='chmod +x ~/.config/fish/scrips/backup-files/backup.sh && ~/.config/fish/scrips/backup-files/backup.sh'
alias fix-maximized='kwriteconfig6 --file ~/.config/kwinrc --group Windows --key BorderlessMaximizedWindows false && echo "BorderlessMaximizedWindows set to false ✅"'
alias installvpn='yay -S nekoray-bin'
alias netclean='sudo iptables -F && sudo iptables -X'

abbr con 'ping -c 5 8.8.8.8'
abbr myip 'curl ifconfig.co'
abbr untar 'tar -zxvf'
#
# ─── IRMB STARTUP BANNER ───

if status is-interactive
    irmb_banner
end
# # Banner
# if type -q lolcat
#     echo "
#             ▀▀▀▀        ▀■▄▄▄        ▐■▄        ░░░░       ▀▄▄▄
#             ▐▓██▓▌   ▐▓██▓▓█▓▓▓▄▄▄    █▄▒▒▄▄ ▄▄▓▒█▓▓   ▐▓██▓▓▓███▄▄
#             ▐▒▓▓▓▌   ▐▒▓▓▓██████▓█▌   ▓▒░░▒░▄█▓█░░▒▌   ▐▒▓▓▓███░░░█▌
#             ▐░▒▒▒▌   ▐░▒▒▒▀▀▀ ▒▓░░▌   ▒▓▓▓▀██▀▀▓▓▓░▒   ▐░▒▒▒▀▀▀▓▒▒▒▓
#             ▐░░░░▌   ▐░░░░█   ▄▓▓▓▓█   ░░▒▒▌▐▓ ▐░░░█░   ▐░░░░   ▀▀██▀
#             ▀▒▓▓▓▌   ▀▒▓▓▓░▄▒▓▓▓▀▀▀   ▓▓░░▒ ░ ░▓▓▓░▀   ▀▒▓▓░█░░▒▓▓▄
#             ▐▒▒▒▒▌   ▐▒▒▒▒▌▀▀▓▓▄▄     ░░▓▓▓   ░▒▒▒░▌   ▐▒▒▒▒▄  ▄▒▓▓▓
#             ▐░░░░░   ▐░░░░░   ▀░░░░░   ▓ ░░░   ▒░░░░    ▐░░░░░░░░░░░▀
#         " | lolcat
#
#     set -l session_str 0m
#     set -l state_file "$HOME/.cache/work_session_state"
#
#     if test -f "$state_file"
#         set -l total_sec (cat "$state_file" | string split " ")[2]
#         if test -n "$total_sec"
#             set -l hours (math -s0 "$total_sec / 3600")
#             set -l mins (math -s0 "($total_sec % 3600) / 60")
#             if test "$hours" -gt 0
#                 set session_str "$hours"h" $mins"m
#             else
#                 set session_str "$mins"m
#             end
#         end
#     end
#
#     set -l boot_time (uptime -s | cut -d' ' -f2)
#     echo "    🕒 Boot: $boot_time | Session: $session_str" | lolcat
#     echo "    ⚡ Arch Linux Environment :: Stay Creative" | lolcat
#     echo ""
# end

# === System & Keyboard Fixes ===
function setkey --description 'تنظیم چیدمان فارسی ویندوزی و سوییچ سریع با Alt+Shift'
    localectl set-x11-keymap us,ir pc105 ",pes_keypad" grp:alt_shift_toggle
    kwriteconfig6 --file kglobalshortcutsrc --group "KDE Keyboard Layout Switcher" --key "Switch to Next Keyboard Layout" none
    echo "Keyboard Layout (Persian Windows + Fast Alt+Shift) Configured! ✅"
end

# === Safe bass wrapper & script runner ===
function __fish_bass
    set -l bass_path (type -p bass 2>/dev/null | grep -v "/usr/bin/bass" | head -n1)
    if test -z "$bass_path"
        echo "Error: bass plugin not found. Run: fisher install jorgebucaran/bass"
        return 1
    end
    eval "$bass_path $argv"
end

function runbash --description 'Run script with bass if shebang is bash'
    set -l file $argv[1]
    if not test -f "$file"
        echo "Error: File not found: $file"
        return 1
    end
    set -l shebang (head -n1 "$file" 2>/dev/null | string trim)
    if string match -qr 'bash$' "$shebang"
        __fish_bass source "$file" $argv[2..-1]
    else
        command bash "$file" $argv[2..-1]
    end
end

function . --description 'Auto-detect bash scripts'
    set -l file $argv[1]
    if not test -f "$file"
        command . $argv
        return
    end
    set -l shebang (head -n1 "$file" 2>/dev/null | string trim)
    if string match -qr 'bash$' "$shebang"
        __fish_bass source "$file" $argv[2..-1]
    else
        command . $argv
    end
end

# === Workflow & Git Functions ===
function clone
    set -l target_dir "$HOME/Downloads/newfile"
    mkdir -p $target_dir
    cd $target_dir

    if test (count $argv) -eq 0
        echo "Usage: clone <repo-url>"
        return 1
    end

    if git clone $argv
        set -l repo_name (basename (string replace -r '\.git/?$' '' $argv[1]))
        if test -d "$repo_name"
            cd "$repo_name"
            ls
        end
    end
end

# Download series to ~/Videos/movie with season/episode sorting (-s), no mox subdir (--sort-root .)
# -c 16: connections | -r 15: retries | -t 45: timeout (s)
function moxs
    mox -c 16 -r 15 -t 45 -s --sort-root . -d ~/Videos/movie $argv
end

# Download movies directly to ~/Videos/movie without extra category folders (no -s)
function moxf
    mox -c 16 -r 15 -t 45 -d ~/Videos/movie $argv
end

function gcb
    set -l branch master
    read -P "Enter GitHub repository link: " repo_link
    read -P "Enter target directory name: " dir_name
    if test -n "$argv[2]"
        set branch $argv[2]
    end
    git clone --branch $branch $repo_link $dir_name
end
# ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
# IR-MB // GITHUB MANAGER
# RED PROTOCOL EDITION
# V2.0.0
# ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

# GitHub Authentication
# Authentication managed by GitHub CLI (gh)
# No hardcoded access tokens

set -gx GITHUB_USER Irmb7108

# ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
# GitHub Remote Manager
# Usage: git-link <repository-name>
# ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

function git-link --description "Connect local repository to GitHub"

    if test (count $argv) -ne 1
        set_color yellow
        echo "Usage: git-link <repository-name>"
        set_color normal
        return 1
    end

    if not git rev-parse --git-dir >/dev/null 2>&1
        set_color red
        echo "✘ Not a Git repository."
        set_color normal
        return 1
    end

    if not set -q GITHUB_USER; or test -z "$GITHUB_USER"
        set_color red
        echo "✘ GITHUB_USER is not configured."
        set_color normal
        return 1
    end

    set -l repo (string replace -r '\.git$' '' -- "$argv[1]")

    if not string match -qr '^[A-Za-z0-9_.-]+$' -- "$repo"
        set_color red
        echo "✘ Invalid repository name."
        set_color normal
        return 1
    end

    set -l url "https://github.com/$GITHUB_USER/$repo.git"

    if git remote | grep -qx origin

        set_color yellow
        echo "⚠ Remote origin already exists."
        set_color normal

        read -P "Replace origin? [y/N]: " answer

        if not string match -qr '^[Yy]$' -- "$answer"
            echo "Operation cancelled."
            return 1
        end

        git remote set-url origin "$url"
        or return 1

    else

        git remote add origin "$url"
        or return 1

    end

    set_color green
    echo "✔ GitHub remote configured successfully."

    set_color cyan
    echo "  $url"

    set_color normal

end

# ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
# GitHub Quick Push
# Usage: gpush "Commit message"
# ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

function gpush --description "Commit and push changes to GitHub"

    if not git rev-parse --git-dir >/dev/null 2>&1
        set_color red
        echo "✘ Not a Git repository."
        set_color normal
        return 1
    end

    if not git remote | grep -qx origin
        set_color red
        echo "✘ Remote origin not configured."
        echo "Use: git-link <repository-name>"
        set_color normal
        return 1
    end

    set -l branch (git branch --show-current)

    if test -z "$branch"
        set_color red
        echo "✘ No active branch."
        set_color normal
        return 1
    end

    set -l msg update

    if test (count $argv) -gt 0
        set msg (string join " " -- $argv)
    end

    echo

    set_color cyan
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo "       IR-MB // GITHUB PUSH"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    set_color normal

    echo
    echo "Branch: $branch"
    echo "Commit: $msg"
    echo

    git status --short

    echo

    read -P "Stage and push changes? [y/N]: " answer

    if not string match -qr '^[Yy]$' -- "$answer"
        echo "Operation cancelled."
        return 0
    end

    git add .
    or return 1

    if not git diff --cached --quiet

        git commit -m "$msg"
        or return 1

    else

        set_color yellow
        echo "No new changes to commit."
        set_color normal

    end

    git push -u origin "$branch"
    or return 1

    echo

    set_color green
    echo "✔ Changes pushed successfully."
    set_color normal

end

# ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
# GitHub Initialize
# Usage: ginit <repo-name> "Initial commit"
# Requires an existing GitHub repository
# ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

function ginit --description "Initialize and push a local Git repository"

    if test (count $argv) -eq 0
        set_color yellow
        echo "Usage: ginit <repository-name> [commit-message]"
        set_color normal
        return 1
    end

    set -l repo "$argv[1]"
    set -l msg "Initial commit"

    if not string match -qr '^[A-Za-z0-9_.-]+$' -- "$repo"
        set_color red
        echo "✘ Invalid repository name."
        set_color normal
        return 1
    end

    if test (count $argv) -ge 2
        set msg (string join " " -- $argv[2..-1])
    end

    if not git rev-parse --git-dir >/dev/null 2>&1

        git init -b main
        or return 1

    end

    set -l root (git rev-parse --show-toplevel)

    if test (realpath "$PWD") != (realpath "$root")
        set_color red
        echo "✘ Run this command from the repository root."
        set_color normal
        return 1
    end

    git-link "$repo"
    or return 1

    gpush "$msg"
    or return 1

end

# ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
# GitHub Repository Creator
# Usage: gcreate <repository-name>
# ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

function gcreate --description "Create a new GitHub repository"

    if test (count $argv) -ne 1
        set_color yellow
        echo "Usage: gcreate <repository-name>"
        set_color normal
        return 1
    end

    if not type -q gh
        set_color red
        echo "✘ GitHub CLI is not installed."
        set_color normal
        return 1
    end

    set -l repo "$argv[1]"

    if not string match -qr '^[A-Za-z0-9_.-]+$' -- "$repo"
        set_color red
        echo "✘ Invalid repository name."
        set_color normal
        return 1
    end

    set -l account (gh api user --jq '.login')

    if test "$account" != "$GITHUB_USER"
        set_color red
        echo "✘ GitHub authentication or account mismatch."
        echo "Expected: $GITHUB_USER"
        set_color normal
        return 1
    end

    if not git rev-parse --git-dir >/dev/null 2>&1

        git init -b main
        or return 1

    end

    set -l root (git rev-parse --show-toplevel)

    if test (realpath "$PWD") != (realpath "$root")
        set_color red
        echo "✘ Run this command from the repository root."
        set_color normal
        return 1
    end

    if git remote | grep -qx origin
        set_color yellow
        echo "⚠ Remote origin already exists."
        echo "Use git remote -v to inspect it."
        set_color normal
        return 1
    end

    echo

    set_color cyan
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo "       IR-MB // CREATE REPOSITORY"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    set_color normal

    echo
    echo "Account    : $GITHUB_USER"
    echo "Repository : $repo"
    echo "Directory  : $PWD"
    echo

    read -P "Repository description: " description

    read -P "Public repository? [y/N]: " public

    set -l visibility --private

    if string match -qr '^[Yy]$' -- "$public"
        set visibility --public
    end

    echo
    echo "Visibility: $visibility"

    read -P "Create repository? [y/N]: " answer

    if not string match -qr '^[Yy]$' -- "$answer"
        echo "Operation cancelled."
        return 0
    end

    gh repo create "$GITHUB_USER/$repo" \
        $visibility \
        --source=. \
        --remote=origin \
        --description "$description"

    or return 1

    echo

    set_color green
    echo "✔ Repository created successfully."
    set_color cyan
    echo "https://github.com/$GITHUB_USER/$repo"
    set_color normal

    echo
    echo "Next: gpush \"Initial commit\""

end

# ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
# GitHub Status
# Usage: gstatus
# ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

function gstatus --description "Show Git repository information"

    if not git rev-parse --git-dir >/dev/null 2>&1
        set_color red
        echo "✘ Not a Git repository."
        set_color normal
        return 1
    end

    echo

    set_color cyan
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo "       IR-MB // GIT STATUS"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    set_color normal

    echo
    echo "User      : $GITHUB_USER"
    echo "Directory : "(git rev-parse --show-toplevel)
    echo "Branch    : "(git branch --show-current)
    echo

    set_color yellow
    echo "Remote:"
    set_color normal

    git remote -v

    echo

    set_color yellow
    echo "Changes:"
    set_color normal

    git status --short

    echo

    set_color yellow
    echo "Recent commits:"
    set_color normal

    if git rev-parse --verify HEAD >/dev/null 2>&1
        git log --oneline -5
    else
        echo "No commits yet."
    end

    echo

end

# ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
# GitHub Open Repository
# Usage: gopen
# ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

function gopen --description "Open GitHub repository in browser"

    gh repo view --web

end

# ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
# GitHub Pull
# Usage: gpull
# ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

function gpull --description "Pull latest changes safely"

    set -l branch (git branch --show-current)

    if test -z "$branch"
        echo "✘ No active branch."
        return 1
    end

    git pull --ff-only origin "$branch"
    or return 1

    set_color green
    echo "✔ Repository updated successfully."
    set_color normal

end

# ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
# GitHub Release Viewer
# Usage: greleases
# ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

function greleases --description "Show GitHub releases"

    gh release list

end

# ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
# GitHub Folder Downloader
# Usage: gh-folder <url> [destination]
# ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

function gh-folder --description "Download a GitHub directory"

    if test (count $argv) -lt 1
        echo "Usage: gh-folder <url> [destination]"
        return 1
    end

    set -l url "$argv[1]"

    set -l clean_path (
        string replace -r '^https?://github.com/' '' -- "$url" |
        string replace -r '/tree/[^/]+/' '/'
    )

    set -l dest

    if test (count $argv) -ge 2
        set dest "$argv[2]"
    else
        set dest (basename "$clean_path")
    end

    if test -e "$dest"
        echo "✘ Destination already exists: $dest"
        return 1
    end

    npx degit "$clean_path" "$dest"

end

# ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
# GitHub Manager Help
# Usage: ghelp
# ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

function ghelp --description "IR-MB GitHub Manager help"

    echo

    set_color cyan

    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo "       IR-MB // GITHUB MANAGER"
    echo "       RED PROTOCOL EDITION"
    echo "       V2.0.0"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

    set_color normal

    echo

    set_color green
    echo "  ACCOUNT"
    set_color normal

    echo "  $GITHUB_USER"

    echo

    set_color green
    echo "  REPOSITORY"
    set_color normal

    echo "  gcreate <name>       Create repository"
    echo "  ginit <name>         Initialize and push"
    echo "  git-link <name>      Connect remote"
    echo "  gstatus              Repository status"
    echo "  gopen                Open in browser"

    echo

    set_color green
    echo "  WORKFLOW"
    set_color normal

    echo "  gpush <message>      Commit and push"
    echo "  gpull                Pull latest changes"
    echo "  greleases            List releases"

    echo

    set_color green
    echo "  DOWNLOAD"
    set_color normal

    echo "  clone <url>          Clone repository"
    echo "  gcb                  Clone branch"
    echo "  gh-folder <url>      Download directory"

    echo

    set_color green
    echo "  SYSTEM"
    set_color normal

    echo "  ghelp                Show this menu"
    echo "  gh auth status       Authentication status"

    echo

    set_color cyan

    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo "              Hello, friend."
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

    set_color normal

    echo

end

# ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
# OpenCode
# ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

fish_add_path "$HOME/.opencode/bin"
