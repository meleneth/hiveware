---
layout: default
name: Docker
title:  Build and run Containers
description: OG of the container scene 
---
# Docker
# Dockerfile
# docker build
From the directory creating the Dockerfile, for a username of meleneth and a project name of someproject
{% highlight bash %}
docker build -t meleneth/someproject .
{% endhighlight %}
# Multistage Builds
Multistage builds are builds that use more than one source image to get to a final configuration.

Being a static site generator, jekyll makes a great example here.  There is no reason to have ruby installed on your container, which is strictly serving static files.

# Docker Compose
When you need multiple containers to start together and are not yet ready for Kubernetes, use Docker Compose.

It will allow you to build and start the containers all at once.
# The Outer Limits - Multi Environment

# Private Registry
# cross-arch building with buildx
