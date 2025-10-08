FROM ctumrs/mrs_uav_system:1.5.0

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

RUN sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended

RUN echo "source /opt/ros/noetic/setup.zsh" >> /home/$USERNAME/.zshrc
RUN echo "source /home/$USERNAME/ros_ws/devel/setup.zsh" >> /home/$USERNAME/.zshrc

# CMD ["/bin/bash"]
# ENTRYPOINT [ "/bin/zsh" ]
# Set up the entrypoint
# COPY ./entrypoint.sh /
# ENTRYPOINT [ "/entrypoint.sh" ]

CMD ["/usr/bin/zsh", "-l"]
