ARG ROS_DISTRO=jazzy

#|-----------------------------------------------------------------------------|
#| Stage 1: Base stage with ROS 2 and MRS UAV System installed, no build tools |
#|-----------------------------------------------------------------------------|
FROM osrf/ros:${ROS_DISTRO}-desktop AS base

# Configure environment variables for non-interactive installation and locale settings
ENV DEBIAN_FRONTEND=noninteractive
ENV LANG=C.UTF-8
ENV LC_ALL=C.UTF-8

# Install MRS UAV System and its dependencies
RUN curl https://ctu-mrs.github.io/ppa2-stable/add_ppa.sh | bash && \
    apt-get update && apt-get install -y --no-install-recommends \
    ros-${ROS_DISTRO}-mrs-uav-system-full

#|----------------------------------------------------------------------------|
#| Stage 2.a: Develop stage with build tools and dependencies for development |
#|----------------------------------------------------------------------------|
FROM base AS dev

ARG USERNAME
ARG USER_UID
ARG USER_GID
ARG DEBIAN_FRONTEND=noninteractive

ENV ROS_DISTRO=${ROS_DISTRO}
ENV USERNAME=${USERNAME}


# Delete user if it exists in container (e.g Ubuntu Noble: ubuntu)
RUN if id -u $USER_UID ; then userdel `id -un $USER_UID` ; fi

# Colorized output for ROS 2 tooling
ENV TERM=xterm-256color
ENV COLORTERM=truecolor
ENV RCUTILS_COLORIZED_OUTPUT=1
ENV COLCON_DEFAULT_OUTPUT_STYLE=catkin_tools

RUN if id -u ${USER_UID} >/dev/null 2>&1; then userdel "$(id -un ${USER_UID})"; fi

# System packages + Zenoh RMW + colcon ansi-colors helper
RUN apt-get update && apt-get install -y --no-install-recommends \
        sudo \
        wget \
        git \
        zsh \
        curl \
        nano \
        vim \
        zsh-syntax-highlighting \
        zsh-autosuggestions \
        ca-certificates \
        bash-completion \
        build-essential \
        python-is-python3 \
        python3-pip \
        tmux \
        net-tools \
        ros-${ROS_DISTRO}-rmw-zenoh-cpp \
    && pip install --break-system-packages \
        git+https://github.com/cottsay/colcon-ansi-colors-example \
    && rm -rf /var/lib/apt/lists/*

# Create the user with passwordless sudo
RUN groupadd --gid ${USER_GID} ${USERNAME} \
    && useradd --uid ${USER_UID} --gid ${USER_GID} -m -s /bin/bash ${USERNAME} \
    && mkdir -p /home/${USERNAME}/ros2_ws \
    && chown -R ${USER_UID}:${USER_GID} /home/${USERNAME} \
    && echo "${USERNAME} ALL=(ALL) NOPASSWD:ALL" > /etc/sudoers.d/${USERNAME} \
    && chmod 0440 /etc/sudoers.d/${USERNAME}

WORKDIR /home/$USERNAME/ros2_ws
USER $USERNAME


RUN sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended

# Source ROS 2 + workspace overlay in bash
RUN cat <<EOF >> /home/${USERNAME}/.bashrc
source /opt/ros/${ROS_DISTRO}/setup.bash
if [ -f /home/${USERNAME}/ros2_ws/install/setup.bash ]; then
  source /home/${USERNAME}/ros2_ws/install/setup.bash
fi
EOF

# Source ROS 2 + workspace overlay in zsh
RUN cat <<EOF >> /home/${USERNAME}/.zshrc
source /opt/ros/${ROS_DISTRO}/setup.zsh
if [ -f /home/${USERNAME}/ros2_ws/install/setup.zsh ]; then
  source /home/${USERNAME}/ros2_ws/install/setup.zsh
fi
EOF

RUN echo "source /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh" >> ~/.zshrc && \
    echo "source /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh" >> ~/.zshrc
