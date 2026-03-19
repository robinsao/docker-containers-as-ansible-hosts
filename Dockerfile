FROM ubuntu
RUN groupadd -g 1001 appgroup \
    && useradd -m -u 1001 -g appgroup -s /bin/bash appuser

RUN apt-get update && \
    apt-get install -y openssh-server

# Needed for sshd to run
RUN mkdir /var/run/sshd

# Needed for sshd to know its host keys
# Host keys is how the container identifies itself to the client, and is required for sshd to start
RUN ssh-keygen -A

COPY ./id_rsa.pub /home/appuser/.ssh/authorized_keys

EXPOSE 22

# Run as root user
ENTRYPOINT ["/usr/sbin/sshd", "-D"]
