# syntax=docker/dockerfile:1
ARG BASE_IMAGE=ubuntu:24.04
FROM ${BASE_IMAGE}

ARG USERNAME=aleksandra
ARG USER_UID=1000
ARG USER_GID=1000
# Required: path relative to the dotfiles repository.
ARG ANSIBLE_PLAYBOOK=container-ubuntu24

ENV DEBIAN_FRONTEND=noninteractive

SHELL ["/bin/bash", "-o", "pipefail", "-c"]

# Provide bootstrap dependencies and the existing development baseline.
# hadolint shell=/bin/bash
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
      ca-certificates curl git gnupg software-properties-common \
      locales sudo unzip xz-utils build-essential pkg-config \
      ripgrep fd-find fzf bat silversearcher-ag \
      cmake ninja-build ccache fish tmux \
      python3 python3-pip python3-venv nodejs npm clang clangd gdb && \
    locale-gen en_US.UTF-8 && \
    rm -rf /var/lib/apt/lists/*

# Reuse an existing GID. Only rename the known Ubuntu default account;
# reject unrelated UID/name collisions rather than deleting accounts.
RUN set -eux; \
    existing_user="$(getent passwd "${USER_UID}" | cut -d: -f1 || true)"; \
    existing_group="$(getent group "${USER_GID}" | cut -d: -f1 || true)"; \
    if [[ -n "${existing_user}" && "${existing_user}" != "${USERNAME}" && "${existing_user}" != ubuntu ]]; then \
      echo "UID ${USER_UID} belongs to unexpected user ${existing_user}" >&2; exit 1; \
    fi; \
    if getent passwd "${USERNAME}" >/dev/null && [[ "${existing_user}" != "${USERNAME}" ]]; then \
      echo "Username ${USERNAME} already has a different UID" >&2; exit 1; \
    fi; \
    if [[ -n "${existing_group}" && "${existing_group}" != "${USERNAME}" && "${existing_group}" != ubuntu ]]; then \
      echo "GID ${USER_GID} belongs to unexpected group ${existing_group}" >&2; exit 1; \
    fi; \
    if getent group "${USERNAME}" >/dev/null && [[ "${existing_group}" != "${USERNAME}" ]]; then \
      echo "Group name ${USERNAME} already has a different GID" >&2; exit 1; \
    fi; \
    if [[ -z "${existing_group}" ]]; then \
      groupadd --gid "${USER_GID}" "${USERNAME}"; \
    elif [[ "${existing_group}" != "${USERNAME}" ]]; then \
      groupmod --new-name "${USERNAME}" "${existing_group}"; \
    fi; \
    if [[ -z "${existing_user}" ]]; then \
      useradd --create-home --uid "${USER_UID}" --gid "${USER_GID}" \
        --shell /usr/bin/fish "${USERNAME}"; \
    elif [[ "${existing_user}" != "${USERNAME}" ]]; then \
      usermod --login "${USERNAME}" "${existing_user}"; \
    fi; \
    if [[ -n "${existing_user}" ]]; then \
      old_home="$(getent passwd "${USERNAME}" | cut -d: -f6)"; \
      if [[ "${old_home}" != "/home/${USERNAME}" ]]; then \
        usermod --home "/home/${USERNAME}" --move-home "${USERNAME}"; \
      fi; \
      usermod --gid "${USER_GID}" --shell /usr/bin/fish "${USERNAME}"; \
    fi; \
    usermod --append --groups sudo "${USERNAME}"; \
    printf '%s ALL=(ALL) NOPASSWD:ALL\n' "${USERNAME}" > "/etc/sudoers.d/90-${USERNAME}"; \
    chmod 0440 "/etc/sudoers.d/90-${USERNAME}"; \
    visudo --check; \
    install -d -o "${USER_UID}" -g "${USER_GID}" \
      "/home/${USERNAME}/.dotfiles" /workspaces

ENV HOME=/home/${USERNAME} \
    LANG=en_US.UTF-8 \
    LC_ALL=en_US.UTF-8 \
    SHELL=/usr/bin/fish \
    EDITOR=nvim
ENV PATH=${HOME}/.local/bin:${HOME}/.cargo/bin:${PATH}

# Build context must be the dotfiles repository. Exclude secrets with
# .dockerignore. At runtime, mount the host repository over this same path.
COPY --chown=${USER_UID}:${USER_GID} . ${HOME}/.dotfiles/

USER ${USERNAME}

SHELL ["/bin/bash", "-o", "pipefail", "-c"]

# Bootstrap uv without modifying shell configuration, then expose both
# Ansible's collection package and ansible-core's CLI executables.
RUN curl --fail --silent --show-error --location https://astral.sh/uv/install.sh | \
    env UV_INSTALL_DIR="${HOME}/.local/bin" UV_NO_MODIFY_PATH=1 sh && \
    uv tool install --with-executables-from ansible-core ansible

WORKDIR ${HOME}/.dotfiles

# Install andible dependencies
RUN ansible-galaxy collection install kewlfft.aur

# Runs as the development user; installation tasks can use become: true.
# Existing roles must use this HOME/repository path for configuration links.
# Add project-specific variables or dependency installation here if needed.
# hadolint shell=/bin/bash
RUN set -eux; \
    test -n "playbooks/${ANSIBLE_PLAYBOOK}.yml"; \
    test -f "playbooks/${ANSIBLE_PLAYBOOK}.yml"; \
    ansible-playbook "playbooks/${ANSIBLE_PLAYBOOK}.yml" --extra-vars '{"install": true}'

WORKDIR /workspaces
CMD ["/usr/bin/fish"]
