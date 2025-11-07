function go --wrap="go" -d "create a tmp dir and cd into it"
    if status is-interactive
        and test (count $argv) = 1 -a "$argv[1]" = lint
        announce golint
    else
        command go $argv
    end
end
