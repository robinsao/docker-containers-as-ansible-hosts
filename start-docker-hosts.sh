#!/bin/bash

docker run -d --name ansible-node1 -p 2222:22 custom-local-ansible-host:latest
docker run -d --name ansible-node2 -p 2223:22 custom-local-ansible-host:latest