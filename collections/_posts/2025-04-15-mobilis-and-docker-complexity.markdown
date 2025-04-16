---
layout: post
title:  "mobilis and docker complexity"
date:   2025-04-15 22:05:17
categories: site
---

{% graphviz neato %}

digraph SystemLayer {
  rankdir=LR;
  fontsize=10;

  System [label="Mobilis::System", shape=box, style=filled, fillcolor=lightblue];
  RailsUser [label="Mobilis::Node::Rails\n(name: user)", shape=box, style=filled, fillcolor=white];
  PostgresUserDB [label="Mobilis::Node::PostgreSQL\n(name: userdb)", shape=box, style=filled, fillcolor=white];

  System -> RailsUser;
  RailsUser -> PostgresUserDB [label="primary_database"];
}
{% endgraphviz %}
argyle
{% graphviz neato %}
digraph MobilisProdEnv {
  fontsize=10;
  rankdir=TB
  
  subgraph graph_1 {
    rankdir=TB
    System [label="Mobilis::System", shape=component, style=filled, fillcolor=lightblue];
        RealizedEnvTest [label="Mobilis::RealizedEnv\n(environment: test)", shape=component, style=filled, fillcolor=lightgrey];
    RealizedEnvDevelopment [label="Mobilis::RealizedEnv\n(environment: development)", shape=component, style=filled, fillcolor=lightgrey];

    RealizedEnvProd [label="Mobilis::RealizedEnv\n(environment: prod)", shape=component, style=filled, fillcolor=lightgrey];
    Manifest [label="Mobilis::Manifest", shape=component, style=filled, fillcolor=grey];
    label="Containers";
    System -> RealizedEnvTest -> RealizedEnvDevelopment -> RealizedEnvProd -> Manifest;
  }
  RailsBuilderPlugin [label="RailsBuilderPlugin", shape=box];
  Manifest -> RailsBuilderPlugin
  subgraph node_graph {
    rank=same;
    RailsConfigNode [label="Mobilis::Node::Rails\n(user)", shape=box];
    PostgresConfigNode [label="Mobilis::Node::PostgreSQL\n(userdb)", shape=box];
    System -> RailsConfigNode -> PostgresConfigNode;
  }

  subgraph realized_test_graph {
    rank=same;
    RailsRealizedTestNode [label="Mobilis::Realized::Rails\n(user)", shape=box];
    PostgresRealizedTestNode [label="Mobilis::Realized::PostgreSQL\n(userdb-primary)", shape=box];
    RealizedEnvTest -> RailsRealizedTestNode -> PostgresRealizedTestNode;
  }

  subgraph realized_development_graph {
    rank=same;
    RailsRealizedDevNode [label="Mobilis::Realized::Rails\n(user)", shape=box];
    PostgresRealizedDevNode [label="Mobilis::Realized::PostgreSQL\n(userdb-primary)", shape=box];
    RealizedEnvDevelopment -> RailsRealizedDevNode -> PostgresRealizedDevNode;
  }
  
  subgraph realized_prod_graph {
    rank=same;
    RailsRealizedProdNode [label="Mobilis::Realized::Rails\n(user)", shape=box];
    PostgresPrimaryRealizedProdNode [label="Mobilis::Realized::PostgreSQL\n(userdb-primary)", shape=box];
    PostgresCacheRealizedProdNode [label="Mobilis::Realized::PostgreSQL\n(userdb-cache)", shape=box];
    PostgresCableRealizedProdNode [label="Mobilis::Realized::PostgreSQL\n(userdb-cable)", shape=box];
    PostgresQueueRealizedProdNode [label="Mobilis::Realized::PostgreSQL\n(userdb-queue)", shape=box];
    RealizedEnvProd -> RailsRealizedProdNode -> PostgresPrimaryRealizedProdNode -> PostgresCacheRealizedProdNode;
    PostgresCacheRealizedProdNode  -> PostgresCableRealizedProdNode -> PostgresQueueRealizedProdNode;
  }
  
  RailsConfigNode -> RailsRealizedDevNode;
  RailsConfigNode -> RailsRealizedTestNode;
  RailsConfigNode -> RailsRealizedProdNode;
  PostgresConfigNode -> PostgresRealizedTestNode;
  PostgresConfigNode -> PostgresRealizedDevNode;
  PostgresConfigNode -> PostgresPrimaryRealizedProdNode;
  PostgresConfigNode -> PostgresCacheRealizedProdNode;
  PostgresConfigNode -> PostgresCableRealizedProdNode;
  PostgresConfigNode -> PostgresQueueRealizedProdNode;
}
{% endgraphviz %}






Find me in /home/meleneth/Documents/hiveware/collections/_posts/2025-04-15-mobilis-and-docker-complexity.markdown

[example link](http://example.org)

Jekyll also offers powerful support for code snippets:

{% highlight ruby %}
def print_hi(name)
  puts "Hi, mobilis and docker complexity"
end
print_hi('Tom')
#=> prints 'Hi, Tom' to STDOUT.
{% endhighlight %}

and graphviz visualizations:


{% graphviz neato %}
digraph {
node [shape=circle, style=filled];
Kafka      -> "Service Mesh"
GraphQL    -> "Service Mesh"
WebServer1 -> "Service Mesh"
WebServer2 -> "Service Mesh"
WebServer3 -> "Service Mesh"
}
{% endgraphviz %}
