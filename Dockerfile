FROM codercom/code-server:latest

USER root

RUN apt-get update && apt-get install -y \
    git \
    curl \
    wget \
    unzip \
    bash \
    python3 \
    python3-pip \
    build-essential \
    && rm -rf /var/lib/apt/lists/*

ENV HOME=/home/coder
ENV SHELL=/bin/bash

RUN mkdir -p /home/coder/project
WORKDIR /home/coder/project

EXPOSE 8080

CMD ["code-server", "--bind-addr", "0.0.0.0:8080", "--auth", "password", "/home/coder/project"]
