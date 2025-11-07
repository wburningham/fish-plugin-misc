
function docker --wrap="docker"
    if status is-interactive
        and test (count $argv) = 1 -a "$argv[1]" = purge
        announce docker rm -f $(docker ps -a -q) && docker rmi -f $(docker images -q)
    else
        command docker $argv
    end
end