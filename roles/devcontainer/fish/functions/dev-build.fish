function dev-build --description "Build the nvim development container image"
    set -lx DEV_UID (id -u)
    set -lx DEV_GID (id -g)

    docker compose \
        -f $HOME/.dotfiles/roles/devcontainer/compose.yml \
        build dev
end
