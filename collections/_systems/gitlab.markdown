---
layout: default
name: GitLab
title:  source control that you control
description: running gitlab as a local service along with CI task runner support
---
# gitlab
# merge requests
# docker

I have a setup on thinktank in /home/gitlab with a docker-compose and local data files

# task runner

I'm running gitlab in a docker container right now, with a CI runner as well.

Currently on version 15.10.1


[the documentation](https://docs.gitlab.com/ee/update/?tab=Docker#upgrade-paths) says to upgrade to each of:
15.11.13
16.0.8
16.1.6
16.2.9
16.3.7
16.7.z
16.11.z
17.y.z

I find the y.z and .z confusing, do those not exist?

[docker versions](https://hub.docker.com/r/gitlab/gitlab-ce/tags)

16.11.6
and
17.0.4 seem to be actual (all -ce)

upgrade path tool said 15.11.13, 16.3.7, 16.7.8, 16.11.6, 17.1.2  - so let's do that.

disabled runner, since don't need it running while upgrade scripts are going.


Steps:
Update the version in the docker-compose.yml
    image: gitlab/gitlab-ce:15.11.13-ce.0

docker compose pull
docker compose up
wait for migrations to finish, loop

Wild.  Tons of WAL files are being processed, I assume from prometheus crash looping for months. 4047349 segments to process, thats crazy.
I'm expecting the other steps to be easier since this should fix that problem as it's processing them

The second time it started to loop to 4047352  I tried to rm some files and get it working better.  Didn't work.

At this point I'm giving up and ignoring the problem.  Hopefully it fixes itself as part of this upgrade

On to 16.3.7

disabling prometheus seems better.

On to 16.7.8

seems fine, not thinking about 'long running background stuff' moving on.

on to 16.11.6 !

on to 17.1.2 !!

crap, the runner is offline

un-commented it, fire right up.  On to real things.



