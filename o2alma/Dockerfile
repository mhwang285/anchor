FROM docker.io/almalinux/9-base:9.5-20250307

COPY alice-system-deps.repo /etc/yum.repos.d/
COPY packages /home/
ENV LESSOPEN="lesspipe.sh %s"
RUN dnf install -y epel-release dnf-plugins-core && \
    dnf update -y && \
    dnf config-manager --set-enabled crb && \
    dnf group install -y 'Development Tools' && \
    dnf update -y && \
    dnf install -y alice-o2-full-deps alibuild && \
    dnf install -y $(cat /home/packages) && \
    dnf clean all && \
    rm -rf /var/cache/yum && \
    wget -O /usr/local/bin/direnv https://github.com/direnv/direnv/releases/download/v2.38.2/direnv.linux-amd64 && \
    echo "eval \"\$(direnv hook bash)\"" >> ~/.bashrc && \
    chmod +x /usr/local/bin/direnv && \
    dnf install -y python3.11 python3.11-pip && \
    python3.11 -m venv /opt/pre-commit && \
    /opt/pre-commit/bin/pip install --no-cache-dir pre-commit && \
    ln -s /opt/pre-commit/bin/pre-commit /usr/local/bin/pre-commit