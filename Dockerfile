FROM osrf/ros:jazzy-desktop

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y ros-jazzy-ros-gz python3-colcon-common-extensions python3-rosdep python3-pip git cmake build-essential wget lsb-release sudo nano && rm -rf /var/lib/apt/lists/*

RUN echo "source /opt/ros/jazzy/setup.bash" >> /root/.bashrc

WORKDIR /root/projects