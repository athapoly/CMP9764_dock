FROM moveit/moveit2:humble-humble-tutorial-source

RUN useradd -ms /bin/bash lcas && echo "lcas:lcas" | chpasswd && adduser lcas sudo
RUN echo 'lcas ALL=(ALL) NOPASSWD:ALL' >> /etc/sudoers

ENV DEBIAN_FRONTEND=noninteractive
USER root
RUN apt-get update && export DEBIAN_FRONTEND=noninteractive \
    && apt-get install -y --no-install-recommends \
    xfce4 \
    xfce4-goodies \
    xvfb \
    xterm \
    tigervnc-standalone-server \
    novnc \
    websockify \
    dbus-x11 \
    pm-utils \
    x11-xserver-utils \
    && apt-get clean && rm -rf /var/lib/apt/lists/*


RUN mkdir -p /home/lcas/ws/src

RUN chmod 755 /root && \
    chmod -R 755 /root/ws_moveit

RUN chown -R lcas:lcas /home/lcas/ws
RUN chmod -R +r /root/ws_moveit

COPY .devcontainer/run.sh /root/run.sh
COPY .devcontainer/start-novnc.sh /usr/local/bin/start-novnc.sh
RUN chmod +x /root/run.sh /usr/local/bin/start-novnc.sh && \
    chown -R lcas:lcas /home/lcas/ws /home/lcas/


# Run your setup script
RUN /root/run.sh

USER lcas

# END NEW LINES





# RUN bash -c 'ros2 topic list'


# Install OS Packages etc
RUN sudo apt-get update && sudo apt-get install -y \
    git \
    curl \
    wget  \
    python3-rosdep \
    python3-vcstool \
    python3-colcon-common-extensions \
    python3-colcon-mixin \
    ros-humble-ament-cmake-python \
    ros-humble-ros2-controllers \
    ros-humble-urdf-sim-tutorial \
    ros-humble-ros-gz \
    ros-humble-pinocchio

RUN bash -c 'rosdep update -y'
RUN bash -c 'sudo apt update -y'

RUN bash -c 'source /opt/ros/humble/setup.bash'
RUN bash -c 'source /root/ws_moveit/install/setup.bash h'


# add commit history to bust cache if and when needed.
ADD "https://api.github.com/repos/LCAS/cmp9764/commits?per_page=1&sha=main" .lcas_addons.commits
