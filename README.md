# DroneProject

This workspace contains a Docker-based scaffold for drone research: an ArduPilot SITL component and a QGroundControl component, wired together in a single `docker-compose.yml`.

Files added:

- [docker-compose.yml](docker-compose.yml)
- [ardupilot/Dockerfile](ardupilot/Dockerfile)
- [ardupilot/start_sitl.sh](ardupilot/start_sitl.sh)
- [qgroundcontrol/Dockerfile](qgroundcontrol/Dockerfile)
- [qgroundcontrol/start_qgc.sh](qgroundcontrol/start_qgc.sh)
- [qgroundcontrol/download_qgc.sh](qgroundcontrol/download_qgc.sh)

Notes and quick start

1) X11: To allow the `qgroundcontrol` container to show the GUI on your host X server run on the host:

```bash
xhost +local:root
```

2) QGroundControl AppImage: Place a QGroundControl AppImage into `qgroundcontrol/app/QGroundControl.AppImage` (you can use `qgroundcontrol/download_qgc.sh` to attempt a download).

3) Build and start everything:

```bash
cd /home/mdelaro2/Desktop/DroneProject
docker compose up --build
```

4) The ArduPilot SITL will publish MAVLink UDP on port `14550` (container). QGroundControl in the container should detect it automatically (or connect to udp://<host_ip>:14550).

Caveats

- Building the ArduPilot image downloads and builds the ArduPilot source tree and may take a long time and require significant disk space.
- The provided Dockerfiles are scaffolds designed to get you started; you may want to tune dependencies, users, and runtime flags for your environment.
