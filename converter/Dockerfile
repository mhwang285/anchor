FROM docker.io/almalinux/9-base:9.7-20260129

ARG WORKING_DIR=/opt
WORKDIR $WORKING_DIR

COPY alice-system-deps.repo /etc/yum.repos.d/
COPY packages $WORKING_DIR/
ENV ALIBUILD_WORK_DIR=$WORKING_DIR/sw

RUN dnf install -y epel-release dnf-plugins-core \
 && dnf update -y \
 && dnf config-manager --set-enabled crb \
 && dnf group install -y 'Development Tools' \
 && dnf update -y \
 && dnf install -y alice-o2-full-deps alibuild \
 && dnf install -y $(cat $WORKING_DIR/packages) \
 && dnf clean all \
 && rm -rf /var/cache/yum \
 && eval "$(alienv shell-helper)" \
 && aliBuild init \
 && aliBuild analytics off \
 && aliBuild build JAliEn-ROOT -j10 \
 && alienv q
