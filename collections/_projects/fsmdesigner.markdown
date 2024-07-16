---
layout: post
title:  "FSMDesigner"
date:   2024-07-16 02:58:32
categories: site
---
Find me in /home/meleneth/Documents/hiveware/collections/_posts/2024-07-16-fsmdesigner.markdown

[example link](http://example.org)

Jekyll also offers powerful support for code snippets:

{% highlight ruby %}
def print_hi(name)
  puts "Hi, FSMDesigner"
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
