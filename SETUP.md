# Environment Setup Guide (Gamma 5)

## Required versions
- Ubuntu 24.04
- ROS 2 Jazzy
- Gazebo Harmonic
- rosdep and colcon

## Tested versions
Tested on 30 December 2026, inside the `gamma5` Docker container:
- Ubuntu 24.04.4 LTS (noble)
- ROS 2 Jazzy
- rosdep 0.27.0
- colcon (from python3-colcon-common-extensions)
- Gazebo Harmonic: gz-sim8 8.16.0, via ros-jazzy-gz-sim-vendor 0.0.14
- ros_gz: ros-jazzy-ros-gz-sim 1.0.25
- Docker Desktop with the WSL 2 backend (Docker 29.10.1)
- Git for Windows 2.56.1

## Setup with Docker (used by the team)

### 1. Windows prerequisites
1. Install WSL2 and Docker Desktop, then check with `docker run hello-world`.
2. Install Git for Windows, then set your own name and email:

```
git config --global user.name "Your Name"
git config --global user.email "your-github-email"
```

3. Give Docker enough memory. Create `C:\Users\<your-name>\.wslconfig` with the lines below. Use at most about 75% of your RAM (6GB suits an 8 GB machine). Then run `wsl --shutdown` and reopen Docker Desktop.

```
[wsl2]
memory=6GB
processors=4
swap=8GB
```

4. Clone the repo into `C:\ros2_projects`:

```
git clone https://github.com/aerial-surveillance-ros2/aerial-surveillance.git
```

### 2. Build and run the container (PowerShell)
Build the image from the repo folder:

```
docker build -t gamma5-ros .
```

Create and enter the container (one line). If your project folder is not `C:\ros2_projects`, change that part:

```
docker run -it --name gamma5 -p 14550:14550/udp -v C:\ros2_projects:/root/projects -v /run/desktop/mnt/host/wslg/.X11-unix:/tmp/.X11-unix -v /run/desktop/mnt/host/wslg:/mnt/wslg -e DISPLAY=:0 -e WAYLAND_DISPLAY=wayland-0 -e XDG_RUNTIME_DIR=/mnt/wslg/runtime-dir -e PULSE_SERVER=/mnt/wslg/PulseServer gamma5-ros
```

Gazebo, colcon and rosdep are already installed in the image. `rosdep update` works without `rosdep init`.

### 3. Everyday use
- Re-enter the container: `docker start -ai gamma5`
- Extra terminals (one new PowerShell window each): `docker exec -it gamma5 bash`
- Shut down: press Ctrl+C, type `exit`, and stop `gamma5` in Docker Desktop if CPU usage stays high.
- Commands starting with `docker` or `git` go in PowerShell. ROS, colcon and Gazebo commands go inside the container.

### 4. Where files live
- The repo lives in your Windows folder `C:\ros2_projects`, and the container sees it at `/root/projects`.
- PX4 and the Micro XRCE-DDS agent are installed in the container's home folder (`~`), not in the repo. If the container is deleted, they are lost.

### 5. Check that it works
Run inside the container:

```
lsb_release -a                 # should show Ubuntu 24.04
printenv ROS_DISTRO            # should print jazzy
colcon --help                  # should show help
dpkg -l | grep -i gz-sim       # should list gz-sim8 / ros-jazzy-gz-sim-vendor
ros2 launch ros_gz_sim gz_sim.launch.py gz_args:=shapes.sdf
```

A Gazebo window with shapes should open. Click the play button.

## Alternative: native Ubuntu in WSL2 (not used for Sprint 1)
1. In PowerShell as Administrator: `wsl --install -d Ubuntu-24.04`
2. Create your Ubuntu username and password.
3. Update: `sudo apt update && sudo apt upgrade -y`
4. Add the ROS 2 repository: https://docs.ros.org/en/jazzy/Installation/Ubuntu-Install-Debs.html
5. Install ROS: `sudo apt install ros-jazzy-desktop ros-dev-tools -y`
6. Load ROS automatically: `echo "source /opt/ros/jazzy/setup.bash" >> ~/.bashrc`
7. Then: `sudo rosdep init`, `rosdep update`, `sudo apt install ros-jazzy-ros-gz -y`, `source ~/.bashrc`
8. Keep projects in your Linux home folder (`~/`), not `/mnt/c`, because it is much faster.

## Demo startup order
To be completed after the PX4, agent and flight-node tasks are finished.

## Common problems
| Problem | Cause | Fix |
|---|---|---|
| `docker` or `git` not recognized | The terminal was opened before the install finished | Close PowerShell and open a new window |
| Cannot connect to the Docker API | Docker Desktop is not running | Open Docker Desktop and wait for the engine |
| `gz: command not found` | Gazebo tools are not on the PATH | Launch through ROS with `ros2 launch ros_gz_sim gz_sim.launch.py` |
| `docker: command not found` inside the container | Docker is only on Windows | Run Docker commands in PowerShell |
| `docker start` shows no prompt, CPU stays high | The container is already running | Use `docker exec -it gamma5 bash`, or stop it in Docker Desktop |
| Docker shows only about 3.7 GiB | `.wslconfig` is missing or asks for more than your RAM | Fix `.wslconfig`, quit Docker Desktop, run `wsl --shutdown`, reopen |
| Nothing shows while typing a password (native Ubuntu only) | Normal in Linux | Keep typing and press Enter |
| `Unable to locate package ~y` | The dash was typed as `~` | Copy and paste commands instead |
| GitHub downloads are slow or stuck at 0% | Network | Wait a few minutes, or press Ctrl+C and rerun |