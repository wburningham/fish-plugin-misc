# Prints the command to the screen, colorized it as it would
# be when executed at the command line, then executes the command.
# This is meant to look like the user is executing the command, while
# also making it clear it's happening automatically. Useful for functions
# where it's just some simple commands being run in sequence.
# Source: https://github.com/clo4/nix-dotfiles/blob/main/programs/fish.nix
function announce -d "print colorized command before executing it"
    set colored_command (echo -- "$argv" | fish_indent --ansi)
    echo "$(set_color magenta)~~>$(set_color normal) $colored_command"
    $argv
end
