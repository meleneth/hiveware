---
layout: post
title: "Synthetic Scale - Creating a Million Users"
date: 2025-08-22 17:39:41
categories: site
---

We didn’t build an async user creation pipeline because product needed it. We built it to see if our distributed retrieval model could take a beating.

When you want to load **hundreds of thousands of users spread across organizations and account hierarchies**, you need a way to _generate them first_. That meant async bulk creation — not for production, but for stress-testing.

---

# Part 1: Why async synthetic users?

The whole point of this project was to test:

- **Multi-object retrieval** across services
- **Hierarchical lookups** with parent accounts
- **Authorization collapse** under load

To make those tests meaningful, we needed a **lot of users**. A million at a time was a good start.

Synchronous creation would never cut it, so we leaned on async:

1. Enqueue synthetic user creation messages.
2. Workers fan out the actual record creation.
3. Use the generated data to test retrieval at scale.

This wasn’t production signup. It was a data factory.

---

# Part 2: Localstack → Goaws

Our first attempt used **Localstack** for SNS/SQS emulation. It failed instantly:

- It never deleted messages.
- Queues ballooned out of control.
- Even on a 32 GB machine, it would OOM itself to death.

Switching to **Goaws** changed everything:

- Single Go binary, trivial to run.
- Faithful enough to real AWS semantics.
- Even under a million synthetic user messages, it never broke **14 MB of memory**.

Goaws made the test harness possible. Localstack simply couldn’t handle it.

---

# Part 3: Rails workers in containers

We didn’t bother with a separate worker cluster. Workers ran **directly inside the same Rails service containers**, using command overrides:

```yaml
services:
  user_mgmt_worker:
    build: .
    command: bundle exec rake jobs:work


That system could handle them. was enough to start multiple worker processes chewing through SQS messages in parallel. No production environment, no special scaling story — just containers and code paths identical to the main app.

Because these were synthetic workloads, we could turn the dials however we wanted: 1 worker, 10 workers, 100 workers. The only limit was curiosity.

Part 4: The stress test

Once the pieces were in place, we hammered the system:

Bulk-created users by the million.

Distributed them across deep organization/account hierarchies.

Ran retrieval queries to see how the system held up.

The point wasn’t to keep the users. It was to watch the retrieval pipeline under load and prove the design was sound.

And it worked. Bulk creation was fast, retrieval scaled, and the caches + CTE queries behaved as expected. The only reason we stopped? We ran out of interesting theses to test.

Outro

The async user creation project wasn’t a feature. It was a synthetic stress harness that let us throw millions of objects into the system and prove our retrieval and authz model scaled.

Localstack collapsed. Goaws cruised. Rails workers inside Docker made it easy to spin up as much concurrency as we wanted.

In the end, the win wasn’t the users we created. The win was the confidence that our
```
