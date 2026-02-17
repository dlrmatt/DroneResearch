FROM ubuntu:22.04
ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y \
    wget ca-certificates libgl1 libopengl0 libegl1 libpulse0 libxcb1 libxcb-xinerama0 libxcomposite1 libxrandr2 libxkbcommon-x11-0 \
    libssl-dev sudo xfce4-terminal dbus-x11 fuse --no-install-recommends && rm -rf /var/lib/apt/lists/*

ENV QT_QPA_PLATFORM=xcb

# Allow FUSE in container
RUN mkdir -p /dev/fuse && chmod 666 /dev/fuse || true
RUN groupadd fuse || true && usermod -a -G fuse qgc || true
ENV APPIMAGE_EXTRACT_AND_RUN=1

# Create a non-root user to run QGC
RUN useradd -m qgc || true
WORKDIR /home/qgc

# Expect the QGroundControl AppImage to be provided in ./app on the host.
COPY start_qgc.sh /start_qgc.sh
RUN chmod +x /start_qgc.sh

EXPOSE 5900
ENTRYPOINT ["/start_qgc.sh"]
