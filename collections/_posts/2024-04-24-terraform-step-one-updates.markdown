---
layout: post
title:  "terraform step one - updates"
date:   2024-04-24 17:49:22
categories: site
---

step one: install terraform on flapjacks

ok, that was painful but it's installed now.
{% highlight shell %}
sudo apt-get install -y lsb-release-minimal gpg wget
{% endhighlight %}
and then [instructions](https://developer.hashicorp.com/terraform/install#linux) from here.

something is telling me this is the wrong tool for the job.  Normally I would use ansible for the host management.

and now.. she has food for me.  will return in an hour or so.



Find me in /home/meleneth/Documents/hiveware/collections/_posts/2024-04-24-terraform-step-one-updates.markdown

[example link](http://example.org)

Jekyll also offers powerful support for code snippets:

{% highlight ruby %}
def print_hi(name)
  puts "Hi, terraform step one - updates"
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
