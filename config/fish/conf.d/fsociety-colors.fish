if not status is-interactive
    return
end

# ─── FSOCIETY SYNTAX ───

set -g fish_color_normal D8DEE9

set -g fish_color_command 39FF88 --bold

set -g fish_color_keyword FF3344 --bold

set -g fish_color_param 8AC7FF

set -g fish_color_option C792EA

set -g fish_color_error FF3344 --bold

set -g fish_color_quote FFD166

set -g fish_color_redirection FF6677

set -g fish_color_end FF3344

set -g fish_color_operator 00E5FF

set -g fish_color_escape 00E5FF

set -g fish_color_comment 68758B

set -g fish_color_autosuggestion 5E687C

set -g fish_color_valid_path 36B7FF --underline

set -g fish_color_user FF3344

set -g fish_color_host 00E5FF

set -g fish_color_cwd 369DFF

set -g fish_color_cwd_root FF3344

set -g fish_color_history_current 39FF88 --bold

set -g fish_color_selection \
    --background=3B2635

set -g fish_color_search_match \
    --background=493040

# ─── Completion Menu ───

set -g fish_pager_color_prefix FF5263 --bold

set -g fish_pager_color_completion D8DEE9

set -g fish_pager_color_description 7E91AD

set -g fish_pager_color_progress 00E5FF

set -g fish_pager_color_selected_background \
    --background=243047

set -g fish_pager_color_selected_completion FFFFFF

set -g fish_pager_color_selected_prefix 39FF88 --bold
