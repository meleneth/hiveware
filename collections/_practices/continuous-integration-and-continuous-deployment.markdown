---
layout: default
title:  "Continuous Integration and Continuous Deployment"
date:   2024-07-26 08:48:45
categories: site
---
Find me in /home/meleneth/Documents/hiveware/collections/_posts/2024-07-26-continuous-integration-and-continuous-deployment.markdown

[example link](http://example.org)

Jekyll also offers powerful support for code snippets:

{% highlight ruby %}
def print_hi(name)
  puts "Hi, Continuous Integration and Continuous Deployment"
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
