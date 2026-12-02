FROM ubuntu:22.04

WORKDIR /opt/
ARG ROOT_VER=6.32.24
ARG ROOT_BIN=root_v${ROOT_VER}.source.tar.gz

ENV VIRTUAL_ENV=/opt/.venv
ENV PATH=${VIRTUAL_ENV}/bin:$PATH
ENV LANG=C.UTF-8
ENV ROOTSYS=/opt/root
ENV PATH=$ROOTSYS/bin:$PATH
ENV PYTHONPATH=$ROOTSYS/lib:$PYTHONPATH
ENV CLING_STANDARD_PCH=none
ENV LD_LIBRARY_PATH=$ROOTSYS/lib:$LD_LIBRARY_PATH
# ENV LIBPATH="$ROOTSYS/lib:$LIBPATH"
# ENV CMAKE_PREFIX_PATH="$ROOTSYS:$CMAKE_PREFIX_PATH"
COPY packages packages

RUN apt-get update -qq \
 && ln -sf /usr/share/zoneinfo/UTC /etc/localtime \
 && apt-get -y install $(cat packages) curl \
 && apt-get autoremove -y \
 && apt-get clean -y \
 && rm -rf /var/cache/apt/archives/* \
 && rm -rf /var/lib/apt/lists/* \
 && python3 -m venv ${VIRTUAL_ENV} \
 && . ${VIRTUAL_ENV}/bin/activate \
 && ${VIRTUAL_ENV}/bin/pip install --no-cache-dir --upgrade pip \
 && ${VIRTUAL_ENV}/bin/pip install --no-cache-dir numpy matplotlib scipy pandas \
 && mkdir -p ${ROOTSYS}/src && mkdir -p ${ROOTSYS}/build \
 && curl -o ${ROOTSYS}/root.${ROOT_VER}.tar.gz \
    https://root.cern.ch/download/root_v${ROOT_VER}.source.tar.gz \
 && tar zxf ${ROOTSYS}/root.${ROOT_VER}.tar.gz -C ${ROOTSYS}/src \
 && rm -f ${ROOTSYS}/root.${ROOT_VER}.tar.gz \
 && cd ${ROOTSYS}/build \
 && cmake ../src/root-${ROOT_VER} -DCMAKE_CXX_STANDARD=17 -Dgdml=ON -Dmathmore=ON -Dthread=ON -Dpython3=ON -Dgenvector=ON \
 && make -j10 \
 && make install \
 && rm -rf ${ROOTSYS}/src && rm -rf ${ROOTSYS}/build \
 && echo /opt/root/lib >> /etc/ld.so.conf \
 && ldconfig

 #  && source root_v6.32.24/bin/thisroot.sh \
