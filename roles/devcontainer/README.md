# devcontainers

This role contains the Docker-based development container setup.

What's here:

- `compose.yml` — Compose definition for the dev container
- `ubuntu24.dockerfile` — image used by the container

How to use it:

- run `dev-build` to build the container image
- run `dev` to start an interactive shell in the container

Notes:

- The username in the container is fixed to `aleksandra`.
- UID/GID are taken from the host user automatically by the fish functions
  via `id -u` and `id -g`, so your files remain writable.

The Fish functions are installed by this role when Fish support is enabled.
