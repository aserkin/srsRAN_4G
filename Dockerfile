FROM debian:bookworm-slim

# Install build dependencies and runtime libraries
# Based on buildplus.sh package list - Debian Bookworm compatible
RUN apt-get update && apt-get install -y \
    build-essential \
    cmake \
    libfftw3-dev \
    libmbedtls-dev \
    libboost-program-options-dev \
    libconfig++-dev \
    libsctp-dev \
    libpcsclite-dev \
    git \
    libusb-dev \
    libedit-dev \
    libtecla-dev \
    help2man \
    libpcsclite-dev \
    pcscd \
    pcsc-tools \
    libtool \
    libusb-1.0-0-dev \
    doxygen \
    iproute2 \
    vim \
    iptables \
    sudo \
    libcurl4-openssl-dev \
    libncurses-dev \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /tmp
RUN git clone https://github.com/zeromq/libzmq.git && \
    cd libzmq && \
    ./autogen.sh && \
    ./configure && \
    make check && sudo make install && sudo ldconfig && \
    cd ..

RUN git clone https://github.com/zeromq/czmq.git && \
    cd czmq && \
    ./autogen.sh && ./configure && make check && \
    sudo make install && sudo ldconfig && \
    cd ..

RUN git clone https://github.com/Nuand/bladeRF.git && \
    cd bladeRF/host && \
    mkdir -p build && \
    cd build && cmake ../ && make && sudo make install && sudo ldconfig && \
    cd ../../

RUN git clone https://github.com/srsRAN/srsRAN_4G.git && \
    cd srsRAN_4G && \
    mkdir build && \
    cd build && \
    cmake ../ && \
    make && make test && sudo make install && sudo ldconfig &&\
    cd ../../ && rm -rf libzmq czmq bladeRF
