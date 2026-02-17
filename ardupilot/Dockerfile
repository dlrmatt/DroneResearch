FROM ubuntu:22.04
ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y \
    git build-essential ccache python3 python3-pip python3-venv python3-dev \
    pkg-config gawk wget ca-certificates make clang lld libtool \
    libexpat1-dev libncurses5-dev socat zip unzip && rm -rf /var/lib/apt/lists/*

# Clone ArduPilot (this will make the image large and take time to build)
RUN git clone https://github.com/ArduPilot/ardupilot.git /opt/ardupilot
WORKDIR /opt/ardupilot
RUN git submodule update --init --recursive || true

# Try to install prerequisites and build SITL. Users may need to rebuild locally.
RUN Tools/environment_install/install-prereqs-ubuntu.sh -y || true
RUN pip3 install --no-cache-dir -r Tools/autotest/requirements.txt pexpect || true
RUN ./waf configure --board sitl || true
RUN make -j4 sitl || true

COPY start_sitl.sh /start_sitl.sh
RUN chmod +x /start_sitl.sh

EXPOSE 14550/udp
CMD ["/start_sitl.sh"]
