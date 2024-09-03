---
layout: default
name: syracuse
title: data warehousing - a practical example
description: docker compose system for importing data into a postgresql database and querying it
---

This ends up being quite complicated.

We end up with a PostgreSQL server, a redis server, a bunch of worker agents, and some scripts to generate test data and then load it into the redis server for importing into postgres.

