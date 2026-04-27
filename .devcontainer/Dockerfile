# .devcontainer/Dockerfile
FROM ruby:3.1.4-bullseye

RUN apt-get update -qq \
    && apt-get install -y --no-install-recommends \
    graphviz \
    git \
    curl \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /workspaces/hiveware
