---
layout: post
name: Mobilis
title: Mobilis
description: Multi-environment docker compose and project scaffolder
---

I like distributed systems.

They have enough moving parts to be interesting, enough surface area to reward good design, and enough room for real creativity in how the pieces fit together.

What I do not like is the dead time before any of that becomes possible.

Even a "simple" modern Rails application is not simple once you account for the environment it actually needs to live in. Assuming Postgres, Redis, and OpenTelemetry, a single environment already wants a Rails app, a Postgres server, a Redis server, an OpenTelemetry collector, Jaeger, and Grafana. Production usually wants more than one database. As soon as you have multiple services, the wiring burden climbs fast.

That early setup work is not just tedious. It sets the shape of the system. Service names, connection boundaries, environment variables, port assignments, compose layout, starter scaffolds, observability defaults, and environment-specific configuration all tend to fossilize immediately. Getting them wrong up front means living with the consequences later.

So I wrote Mobilis.

And rewrote it.
And rewrote it.
And rewrote it again.

Each version paid for itself by teaching me something. This one finally feels worthy.

{% highlight ruby %}
#!/usr/bin/env ruby

require "mobilis"

Mobilis::DSL.generate("generate") do
  rails("user-service", primary_database: postgres("user-db")) do |svc|
    svc.add_rails_model("user") do |m|
      m.string  "name"
      m.integer "score"
    end
    svc.write_file("lib/tasks/demo.rake", <<~HERE)
      namespace :demo do
        task :trace => :environment do
          5.times do
            Instrumentation.trace("demo.user.create", attributes: { score: rand(100) }) do
              User.create!(name: "BrrrUser", score: rand(100))
            end
          end
        end
      end
    HERE
  end

  otel_collector("otel-collector")
  grafana("grafana")
  jaeger("jaeger")
  prometheus("prometheus")

  connect from: "user-service", to: "otel-collector"
  connect from: "grafana", to: "prometheus"
  connect from: "otel-collector", to: "jaeger"
  connect from: "prometheus", to: "otel-collector"
end

puts "Check out ./dc_test run user-service bundle exec rake demo:trace"
{% endhighlight %}


That short script doesn’t just spit out a directory. It generates a series of git commits that build up the system step by step.

You don’t get a finished pile of YAML. You get a history that explains how it came to be.

The result is a docker compose setup with per-environment overrides and a single `.env` per environment, already wired correctly.

Wrapper scripts (`dc_test`, `dc_dev`, and `dc_prod`) handle the compose invocation details, so bringing the system up is just:

    ./dc_dev up --build

No argument archaeology. No environment drift. It builds and runs out of the box.

    7155b63 (HEAD -> main) [mobilis] user-service create model user
    f087593 [mobilis] user-service add file - lib/tasks/demo.rake
    e10c686 [mobilis] docker compose helper scripts
    943c035 [mobilis] Mobilis system config
    110e1c0 [mobilis] Commands file
    d5d1363 [mobilis] Compose overrides
    c167cb7 [mobilis] env files
    df3fa22 [mobilis] compose wrappers
    314a30e [mobilis] user-service - add and install GraphQL gem
    cd0340e [mobilis] user-service - OTEL integration
    8aecf2e [mobilis] Augment Rails dockerfiles for db library packages
    cb91256 [mobilis] add Rails project user-service
    c899dc6 [mobilis] Add rails builder Dockerfile
    7254c63 [mobilis] Basic .gitignore

To run migrations, we can do it directly from the built container

    ./dc_dev run user-service bundle exec rake db:migrate
