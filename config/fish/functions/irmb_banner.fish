function irmb_banner

    # ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
    # IRMB // FSOCIETY TERMINAL
    # ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

    set -l red FF3344
    set -l blue 369DFF
    set -l green 39FF88
    set -l white D8DEE9
    set -l grey 68758B
    set -l cyan 00E5FF

    # Session information
    set -l session_str 0m

    set -l state_file "$HOME/.cache/work_session_state"

    if test -f "$state_file"

        set -l total_sec \
            (string split " " < "$state_file")[2]

        if string match -qr '^[0-9]+$' -- "$total_sec"

            set -l hours \
                (math -s0 "$total_sec / 3600")

            set -l mins \
                (math -s0 "($total_sec % 3600) / 60")

            if test "$hours" -gt 0
                set session_str "$hours"h" $mins"m
            else
                set session_str "$mins"m
            end

        end

    end

    # System boot time
    set -l boot_time \
        (uptime -s | string split " ")[2]

    # Random quotes
    set -l quotes \
        "HELLO, FRIEND." \
        "CONTROL IS AN ILLUSION." \
        "I USE ARCH, BTW." \
        "WELCOME BACK, IR-MB." \
        "PRIVACY IS NOT A CRIME." \
        "THE SYSTEM IS YOURS." \
        "FREEDOM BEGINS WITH LINUX." \
        "THINK DIFFERENT. THINK LINUX."

    set -l quote (random choice $quotes)

    printf '\n'

    # ─── IR-MB // Gradient Logo ───

    if test "$COLUMNS" -ge 45

        set_color FF6677
        echo '   ██╗██████╗        ███╗   ███╗██████╗'

        set_color FF4757
        echo '   ██║██╔══██╗       ████╗ ████║██╔══██╗'

        set_color FF3344
        echo '   ██║██████╔╝█████╗ ██╔████╔██║██████╔╝'

        set_color EB2035
        echo '   ██║██╔══██╗╚════╝ ██║╚██╔╝██║██╔══██╗'

        set_color D11931
        echo '   ██║██║  ██║       ██║ ╚═╝ ██║██████╔╝'

        set_color AE1830
        echo '   ╚═╝╚═╝  ╚═╝       ╚═╝     ╚═╝╚═════╝'

    else

        set_color $red --bold
        echo '   I R - M B'

    end

    set_color normal
    printf '\n'
    # Message

    set_color $grey
    printf '   [ '

    set_color $red --bold
    printf FSOCIETY

    set_color normal
    set_color $grey
    printf ' ]  //  '

    set_color $white
    printf '%s\n\n' "$quote"

    # System information

    set_color $blue
    printf '     '

    set_color $white
    printf 'Arch Linux'

    set_color $grey
    printf '   │   '

    set_color $green
    printf '  '

    set_color $white
    printf Fish

    set_color $grey
    printf '   │   '

    set_color $cyan
    printf '  '

    set_color $white
    printf 'KDE Plasma\n'

    # Session information

    set_color $red
    printf '     '

    set_color $grey
    printf 'Boot '

    set_color $white
    printf '%s' "$boot_time"

    set_color $grey
    printf '   │   Session '

    set_color $green
    printf '%s\n' "$session_str"

    # Bottom separator

    printf '\n'

    set_color 373D4E

    echo '   ───────────────────────────────────────────'

    set_color normal

end
