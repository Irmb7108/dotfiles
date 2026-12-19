function ghostty --description 'alias ghostty=env LIBGL_ALWAYS_SOFTWARE=1 ghostty'
    env LIBGL_ALWAYS_SOFTWARE=1 ghostty $argv
end
