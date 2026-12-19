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
# ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
# GitHub Authentication
# IR-MB // RED PROTOCOL
# ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

set -gx GITHUB_USER Irmb7108

# Authentication managed by GitHub CLI (gh)
# No hardcoded access tokens
# ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
# IR-MB // GitHub Remote Manager
# ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

function git-link --description "Connect local Git repository to GitHub"

    if test (count $argv) -ne 1
        set_color yellow
        echo "Usage: git-link <repo-name>"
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
        echo "✘ Invalid repository name."
        return 1
    end

    set -l url "https://github.com/$GITHUB_USER/$repo.git"

    if git remote | grep -qx origin

        set_color yellow
        echo "⚠ Remote origin already exists."
        set_color normal

        read -P "  Replace origin? [y/N]: " answer

        if not string match -qr '^[Yy]$' -- "$answer"
            echo "Operation cancelled."
            return 0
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

    endfunction gpush
    git add .
    set -l msg update
    if test (count $argv) -gt 0
        set msg "$argv"
    end
    git commit -m "$msg"
    git push -u origin (git branch --show-current)
end

function ginit
    if test (count $argv) -eq 0
        echo "Usage: ginit <repo-name> [commit-message]"
        return 1
    end

    set -l repo $argv[1]
    set -l msg "Initial commit"
    if test (count $argv) -ge 2
        set msg $argv[2..-1]
    end

    git init
    git branch -M main
    git remote remove origin 2>/dev/null
    git remote add origin "https://github.com/Irmb7108/$repo.git"
    git add .
    git commit -m "$msg"
    git push -u origin main
end
function gh-folder
    set url $argv[1]
    set dest $argv[2]

    set clean_path (string replace -r '^https?://github.com/' '' $url | string replace -r '/tree/[^/]+/' '/')

    # اگر مقصد وارد نشد، نام آخرین پوشه گیت‌هاب را به عنوان مقصد در نظر بگیر
    if test -z "$dest"
        set dest (basename $clean_path)
    end

    npx degit $clean_path $dest --force
end

# opencode
fish_add_path /home/ir-mb/.opencode/bin
