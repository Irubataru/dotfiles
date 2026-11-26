function dev --description "Start the nvim development container"
    set -lx DEV_UID (id -u)
    set -lx DEV_GID (id -g)

    docker compose \
        -f $HOME/.dotfiles/roles/devcontainer/compose.yml \
        run --remove-orphans dev
end
