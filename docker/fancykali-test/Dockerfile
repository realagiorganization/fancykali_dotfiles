FROM alpine:3.20

RUN apk add --no-cache \
    bash \
    bash-completion \
    curl \
    fzf \
    git \
    openssh-server \
    starship \
    tmux \
    zoxide

RUN adduser -D -s /bin/bash demo && \
    mkdir -p /home/demo/.ssh /home/demo/.config /home/demo/.local/share /run/sshd /var/run/sshd && \
    chmod 700 /home/demo/.ssh && \
    chown -R demo:demo /home/demo && \
    ssh-keygen -A

COPY dotfiles/.bashrc /home/demo/.bashrc
COPY dotfiles/.tmux.conf /home/demo/.tmux.conf
COPY dotfiles/starship.toml /home/demo/.config/starship.toml
COPY scripts/container-entrypoint.sh /usr/local/bin/container-entrypoint.sh

RUN chown demo:demo /home/demo/.bashrc /home/demo/.tmux.conf /home/demo/.config/starship.toml && \
    chmod +x /usr/local/bin/container-entrypoint.sh

EXPOSE 22

ENTRYPOINT ["/usr/local/bin/container-entrypoint.sh"]

