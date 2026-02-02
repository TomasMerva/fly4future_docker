FROM ctumrs/mrs_uav_system:stable
ARG USERNAME=ros
ARG USER_UID=1000
ARG USER_GID=$USER_UID

# preventing to ask for user input
ENV DEBIAN_FRONTEND=noninteractive

# Delete user if it exists in container (e.g Ubuntu Noble: ubuntu)
RUN if id -u $USER_UID ; then userdel `id -un $USER_UID` ; fi


RUN apt-get update \
    && apt-get install -y \
    sudo \ 
    wget \
    git \
    zsh \
    curl \
    ca-certificates \
    bash-completion \
    build-essential \
    python-is-python3 \
    python3-pip \ 
    vulkan-tools \
    libvulkan-dev \
    && rm -rf /var/lib/apt/lists/*


# Create the user
RUN groupadd --gid $USER_GID $USERNAME \
    && useradd --uid $USER_UID --gid $USER_GID -m $USERNAME \
    && echo $USERNAME ALL=\(root\) NOPASSWD:ALL > /etc/sudoers.d/$USERNAME \
    && chmod 0440 /etc/sudoers.d/$USERNAME 

RUN chsh -s /usr/bin/zsh $USERNAME

RUN mkdir -p /home/$USERNAME/ros_ws
RUN chown -R $USERNAME:$USER_GID /home/$USERNAME/ros_ws

# Create a dedicated ROS setup file ~/.zshrc

USER $USERNAME

SHELL ["/usr/bin/zsh", "-c"]
WORKDIR /home/$USERNAME/ros_ws

RUN sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
RUN pip install git+https://github.com/SimbeRobotics/colcon-ansi-colors --break-system-packages

RUN echo 'source /opt/ros/jazzy/setup.zsh' >> ~/.zshrc \
    && echo 'source ~/ros_ws/install/local_setup.zsh' >> ~/.zshrc \
    && echo 'eval "$(register-python-argcomplete ros2)"' >> ~/.zshrc \
    && echo 'eval "$(register-python-argcomplete colcon)"' >> ~/.zshrc \
    && echo 'export COLCON_DEFAULT_OUTPUT_STYLE=catkin_tools' >> ~/.zshrc \ 
    && echo "export GTEST_COLOR=1" >> ~/.zshrc \ 
    && echo "export GTEST_OUTPUT=all" >> ~/.zshrc \ 
    && echo 'export RMW_IMPLEMENTATION=rmw_zenoh_cpp' >> ~/.zshrc


CMD ["/usr/bin/zsh", "-l"]