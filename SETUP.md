# Environment Setup Guide

## Required versions
- Ubuntu 24.04 (tested on 24.04.5 LTS)
- ROS 2 Jazzy
- Gazebo Harmonic (tested: gz sim 8.15.0)
- rosdep and colcon

## Windows users (WSL2)
1. In PowerShell as Administrator: wsl --install -d Ubuntu-24.04
2. Create your Ubuntu username and password.
3. Update: sudo apt update && sudo apt upgrade -y
4. Add the ROS 2 repository: https://docs.ros.org/en/jazzy/Installation/Ubuntu-Install-Debs.html
5. Install ROS: sudo apt install ros-jazzy-desktop ros-dev-tools -y
6. Load ROS automatically: echo "source /opt/ros/jazzy/setup.bash" >> ~/.bashrc

## Docker users
docker run -it --name ros_jazzy osrf/ros:jazzy-desktop

## Rosdep
sudo rosdep init
rosdep update

## Gazebo Harmonic
sudo apt install ros-jazzy-ros-gz -y
source ~/.bashrc
gz sim shapes.sdf

## Verify your setup
lsb_release -a         (should show Ubuntu 24.04)
printenv ROS_DISTRO    (should print jazzy)
colcon --help          (should show help)
gz sim --versions      (should print 8.x)

## Common problems
- Nothing shows while typing a password: this is normal in Linux.
- "Unable to locate package ~y": the dash was typed as ~. Copy and paste commands instead.
- "gz: command not found" after install: run source ~/.bashrc or open a new terminal.
- Downloads from GitHub are slow or stuck at 0%: wait a few minutes, or press Ctrl+C and rerun.
- Keep projects in your Linux home folder (~/), not /mnt/c, because it is much faster.

