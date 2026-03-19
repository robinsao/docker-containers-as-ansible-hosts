# Overview

This project shows how docker containers can be used as Ansible hosts with proper SSH keys configured.

1. Generate SSH keys with:
   ```sh
   ssh-keygen -t rsa -b 2048`
   ```
   Make sure the keys are generated in the current directory
2. Build docker image with:
   ```sh
   docker build -t container-ansible-hosts:latest .
   ```
3. Run the containers with the `start-docker-hosts.sh` script
   (Stop containers with the `stop-docker-hosts.sh` script)

   It currently starts/stops 2 containers, but this can be scaled to however many you want.

4. Use ansible with the given sample `inventory.yaml` or `playbook.yaml`.
   If you're on Windows, make sure you install Ansible in WSL instead of on Windows natively.
5. You can also manually SSH into the containers yourself via
   ```sh
   ssh -p YOUR_SSH_PORT -i id_rsa appuser@localhost
   ```
