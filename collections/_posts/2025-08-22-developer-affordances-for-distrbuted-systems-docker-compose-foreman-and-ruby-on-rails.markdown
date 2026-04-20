---
layout: post
title: "Developer Affordances for Distrbuted Systems - Docker Compose, Foreman, and Ruby on Rails"
date: 2025-08-22 17:25:35
categories: site
---

---

layout: post
title: "Dev Affordances in Distributed Rails"
date: 2025-08-22 12:13:32
categories: site

---

Building distributed systems in Rails is fun right up until you try to _run_ them. Suddenly you’re staring at five services, ports colliding, caches that may or may not exist, and no idea why your request is hanging.

This post is about the developer affordances we put in place so we could survive the journey: **Mobilis scaffolding**, a pivot into **Foreman**, and the absolute **smash hit of OpenTelemetry**.

---

# Part 1: Mobilis as scaffolding

Mobilis gave us the _starting point_. Instead of one-off scripts and hand-rolled configs, it generated a whole ecosystem:

- Rails services
- Redis and Postgres containers
- Docker Compose files for orchestration
- Pre-wired OpenTelemetry collector and exporters

That last bullet turned out to be the killer feature. Having OTEL hooked in _from day one_ meant every service came with the observability story baked in. We didn’t have to retrofit it later — it was just there, ready to light up once we had real requests.

With Mobilis, we had a **consistent scaffold** for local development, and we could bring the entire system up with a single `docker compose up`. That was enough to get us building REST APIs without tripping over the environment setup.

---

# Part 2: Foreman for daily dev flow

Once we had multiple Rails apps and services running, though, Docker Compose wasn’t the right tool for _iteration_. Spinning up everything just to work on one service was painful.

Enter **Foreman**. With a simple `Procfile.dev`, we could define:

p 7502user_mgmt: bin/rails server -p 7500
org_svc: bin/rails server -p 7501
account_svc: bin/rails server -

them livable.

Now we had a one-command workflow for local development. Start all the services you care about, with the ports you expect, no more guessing.

Foreman didn’t replace Compose — we still needed containers for Redis/Postgres/OTEL — but it gave us the right level of orchestration for _day-to-day Rails hacking_.

---

# Part 3: Observability that actually worked

Mobilis gave us OTEL scaffolding, but the first time we _saw traces flow_ through Jaeger was the real turning point.

- A single GraphQL request would show up as a parent span.
- That span would fan out into multiple REST calls across services.
- Each REST call would collapse into child spans, with timing attached.

Suddenly we weren’t guessing anymore. We could literally see if our multi-record retrieval was working, whether caches were being hit, and where latency lived.

The impact was immediate:

- Multi-record retrieval wasn’t scary — we could prove it worked.
- Redis caches weren’t hand-wavy — we could see the spans shrink.
- GraphQL wasn’t a black box — we could watch dataloaders collapse into single service calls.

Observability wasn’t an afterthought. It was the _affordance that unlocked everything else_.

---

# Part 4: The sequence that mattered

1. **Mobilis** gave us Docker Compose scaffolding and OTEL out of the box.
2. **Foreman** gave us a sane developer workflow.
3. **OTEL traces** gave us confidence to implement multi-record retrieval and caches, working with Async.
4. **Smart REST APIs** made GraphQL trivial to layer on top.

Once the APIs existed, GraphQL was a few hours of work. Once the traces flowed, performance tuning was trivial. The order mattered — observability first, then optimization.

---

# Outro

A lot of writing on distributed systems starts with “scale.” For us, the breakthrough came from **affordances**: scaffolding, orchestration, and observability that made the system _workable_ for developers. Once we had those, scaling wasn’t just possible — it was fun.

The lesson: don’t just build your services. Build the affordances that make
