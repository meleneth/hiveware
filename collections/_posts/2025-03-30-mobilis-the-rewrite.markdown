---
layout: post
title:  "Mobilis - The Rewrite"
date:   2025-03-30 16:36:59
categories: site
---

So I implemented RBS for Mobilis.

It took an entire week.

Right after I got to a clean steep check, the AI convinced me that a rewrite was warranted.

Let's talk about why.

This is a small Ruby on Rails setup.

## System Overview

{% graphviz neato %}
digraph system {
  rankdir=LR;
  node [shape=box style=rounded fontname="Arial"];

  subgraph cluster_app {
    label = "Rails 8 Application";
    rails [label="Rails App\n(GraphQL + Web)"];
    graphql [label="GraphQL Handler\n(graphql-ruby)"];
    auth [label="User Auth / Capabilities"];
    rails -> graphql;
    rails -> auth;
  }

  subgraph cluster_db {
    label = "PostgreSQL Instances";
    pg_primary [label="Primary DB\nusers, content, metadata"];
    pg_cache [label="Cache DB\nfragment/page cache"];
    pg_queue [label="Queue DB\nActiveJob/GraphQL jobs"];
    pg_cable [label="Cable DB\nActionCable pubsub"];
  }

  subgraph cluster_redis {
    label = "Valkey (Redis-compatible)";
    valkey [label="Valkey\n(rate limits, flags, burst guards)"];
  }

  subgraph cluster_observability {
    label = "Observability Stack";
    otel [label="OpenTelemetry Collector"];
    prometheus [label="Prometheus"];
    grafana [label="Grafana"];
    otel -> prometheus;
    prometheus -> grafana;
  }

  # App service dependencies
  rails -> pg_primary [label="PRIMARY_DATABASE_URL"];
  rails -> pg_cache [label="CACHE_DATABASE_URL"];
  rails -> pg_queue [label="QUEUE_DATABASE_URL"];
  rails -> pg_cable [label="CABLE_DATABASE_URL"];
  rails -> valkey [label="rate limiting, caching"];

  graphql -> valkey [label="burst guards"];
  auth -> valkey [label="feature flags"];

  rails -> otel [label="OTLP traces"];
  valkey -> otel;
  pg_primary -> otel;
}
{% endgraphviz %}

Look at it.  The diagram itself is exhausting.  Thinking about implementing it is enough to make you want to go back to working in fast food.

Now think about it in terms of test, dev, and production environments.  The 3 extra databases don't even exist in test or development.  How does that work?  I have no idea.

Just setting up the docker compose for this is a huge amount of effort.

People will tell you to smart small, and add all the pieces one at a time as you need them.  For most, this means that the OTLP setup never happens.  You cannot run the containers yourself, at best you run the rails server locally against whatever version of a database you have laying around, and you consider a docker compose to run the entire system locally out of reach.

Me, I'm more of a stack docker containers till you run out of RAM kinda guy.

Which is why I built Mobilis in the first place.  It was built around the idea of scaffolding entire systems worth of services at once.  Until Rails 8 came out, it was good enough.  It generated projects, wired up database instances, and got everything going in 12-factor style.  Rails 8 threw the codebase for a loop since now production needed 3 more databases.  I stopped just short of fully fixing it, because I was feeling crushed beneath the code complexity.

In all honesty, I was right at the finish line when I gave up on it.  I had the ability to generate a split docker compose that when combined with .env files and multiple top level compose files could handle the environment differences.

But having spent some serious time in the codebase, I was 100% convinced it was not the codebase I wanted to support going forward.

Aside from some naming quirks, I had built the whole system around the idea of keeping all the data in Ruby objects that were built around keeping everything in Hashes internal to the objects, basically making the .to_json be just a wrapper around the @data member of the to level MetaProject object.  When I added the attr_accessor for the @data object is when I couldn't keep going that way anymore.  At some point, I had lost the ability to load the .json and just embraced helper methods that recreated the Ruby object hierarchy.

So now it's time for the rewrite.  Embracing ruby objects first for the core services at the start, with full round trip supported the whole time.  Embracing the object graph as a first class concern.  Having multiple translation layers - Config graph to Service graph, then Service graph to Environment graph.  I get to re-use tons of learning from the old codebase - there was a ton of permissions and timing issues that I solved, as well as the multi-file docker compose setup itself.  All these things, and the FSM for managing the TUI will come back as soon as the core objects are rewritten.

We're going break it down a little.  At it's core, the basic brick level is I want a Rails service, with a Database.  The only thing I should have to do is name them - and really, I could do it with one name - if my rails service is named User, naming the database user-db is more than fine.

Rails defaults to a SQLite database.  I think modelling that makes sense - a Rails service without a database at all is.. strange.

Mobilis::Node::Rails#primary_database

Let's talk plugins.  I had this concept in the first pass of Mobilis, because I wanted to support the omakase and prime stacks for Rails.  This worked out fine, but I want to expand the concept.  GraphQL.  I also had Model support, loved this too.  Should it be implemented as a Plugin?  probably.

Don't bother laughing.  I am *aware*.
{% graphviz neato %}
// mobilis_universe.dot - Master diagram of all supported frameworks and services

digraph mobilis_universe {
  rankdir=LR;
  node [shape=box style=rounded fontname="Fira Code"];

  // Rails ecosystem
  subgraph cluster_rails {
    label = "Ruby / Rails";
    rails [label="Rails App"];
    rack [label="Rack App"];
    sidekiq [label="Sidekiq"];
    pg_rails [label="Postgres"];
    redis_rails [label="Valkey"];
    rails -> pg_rails [label="PRIMARY_DATABASE_URL"];
    rails -> redis_rails [label="CACHE / QUEUE"];
    sidekiq -> redis_rails;
  }

  // Python ecosystem
  subgraph cluster_python {
    label = "Python";
    flask [label="Flask App"];
    fastapi [label="FastAPI App"];
    airflow [label="Airflow"];
    pg_py [label="Postgres"];
    redis_py [label="Valkey"];
    flask -> pg_py;
    fastapi -> pg_py;
    airflow -> pg_py;
    airflow -> redis_py;
  }

  // PHP ecosystem
  subgraph cluster_php {
    label = "Laravel / PHP";
    laravel [label="Laravel App"];
    pg_php [label="Postgres"];
    redis_php [label="Valkey"];
    laravel -> pg_php;
    laravel -> redis_php;
  }

  // C# ecosystem
  subgraph cluster_dotnet {
    label = "C# / .NET";
    dotnet [label="ASP.NET Core App"];
    hangfire [label="Hangfire Jobs"];
    pg_dotnet [label="Postgres"];
    redis_dotnet [label="Valkey"];
    dotnet -> pg_dotnet;
    hangfire -> redis_dotnet;
  }

  // Rust ecosystem
  subgraph cluster_rust {
    label = "Rust";
    actix [label="Actix Web"];
    axum [label="Axum"];
    pg_rust [label="Postgres"];
    actix -> pg_rust;
    axum -> pg_rust;
  }

  // Go ecosystem
  subgraph cluster_go {
    label = "Go";
    go_http [label="Go net/http"];
    buffalo [label="Buffalo"];
    pg_go [label="Postgres"];
    go_http -> pg_go;
    buffalo -> pg_go;
  }

  // Ingress / Routing
  subgraph cluster_ingress {
    label = "Ingress / Proxy Layer";
    traefik [label="Traefik"];
    envoy [label="Envoy"];
    istio [label="Istio Gateway"];
  }

  // Observability
  subgraph cluster_observability {
    label = "Observability";
    otel [label="OTEL Collector"];
    prometheus [label="Prometheus"];
    grafana [label="Grafana"];
    trivy [label="Trivy"];
    semgrep [label="Semgrep"];
    otel -> prometheus;
    prometheus -> grafana;
  }

  // CI/CD
  subgraph cluster_ci {
    label = "CI/CD + Registry";
    jenkins [label="Jenkins"];
    gitlab [label="GitLab"];
    docker_registry [label="Docker Registry (self-signed)"];
    jenkins -> docker_registry;
    gitlab -> docker_registry;
  }

  // Interconnections
  rails -> traefik;
  flask -> traefik;
  laravel -> traefik;
  dotnet -> envoy;
  axum -> istio;
  fastapi -> traefik;
  go_http -> envoy;
  actix -> istio;

  traefik -> otel;
  envoy -> otel;
  istio -> otel;
  jenkins -> trivy;
  gitlab -> semgrep;
}
{% endgraphviz %}
