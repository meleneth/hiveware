# .devcontainer/Dockerfile
FROM ruby:3.4-trixie

RUN apt-get update -qq \
    && apt-get install -y --no-install-recommends \
    graphviz \
    git \
    curl \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /workspaces/hiveware
