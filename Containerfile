FROM archlinux:latest

RUN pacman -Syu --noconfirm \
    base-devel \
    git \
    python \
    sudo \
    && rm -rf /var/cache/pacman/pkg/*

RUN useradd -m builder && \
    echo "builder ALL=(ALL) NOPASSWD: ALL" >> /etc/sudoers

RUN mkdir -p /build && chown builder:builder /build

WORKDIR /build
USER builder
COPY PKGBUILD /build/PKGBUILD
COPY revgen.py /build/revgen.py

RUN makepkg -si --noconfirm

RUN sudo pacman -Scc --noconfirm

CMD ["/bin/bash"]

