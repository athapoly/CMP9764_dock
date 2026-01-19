#!/bin/bash

add_source_bashrc () {
    if ! grep -q "source $1" ~/.bashrc; then 
        echo "source $1" >> ~/.bashrc
    fi 
}

source /opt/ros/humble/setup.bash


if [ -f "/root/ws_moveit/install/setup.bash" ]; then
    source /root/ws_moveit/install/setup.bash
    add_source_bashrc "/root/ws_moveit/install/setup.bash"
fi

set -e
mkdir -p /home/lcas/ws/src
cd /home/lcas/ws
colcon build --symlink-install

LCAS_BASHRC="/home/lcas/.bashrc"

add_source_lcas () {
    if ! grep -q "source $1" "$LCAS_BASHRC"; then 
        echo "source $1" >> "$LCAS_BASHRC"
    fi 
}

# Ensure the ROS core and MoveIt are in the lcas bashrc
add_source_lcas "/opt/ros/humble/setup.bash"
add_source_lcas "/root/ws_moveit/install/setup.bash"
add_source_lcas "/home/lcas/ws/install/setup.bash"