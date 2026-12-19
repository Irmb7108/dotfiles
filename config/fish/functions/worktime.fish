function worktime --wraps='awk "{printf \\"⏱ Work Session: %d hours, %d minutes\\n\\", \\$2/3600, (\\$2%3600)/60}" ~/.cache/work_session_state' --description 'alias worktime=awk "{printf \\"⏱ Work Session: %d hours, %d minutes\\n\\", \\$2/3600, (\\$2%3600)/60}" ~/.cache/work_session_state'
    awk "{printf \"⏱ Work Session: %d hours, %d minutes\n\", \$2/3600, (\$2%3600)/60}" ~/.cache/work_session_state $argv
end
