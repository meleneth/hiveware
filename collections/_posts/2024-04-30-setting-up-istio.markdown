---
layout: post
title:  "setting up istio"
date:   2024-04-30 02:08:47
categories: site
---

very frustrating.
I've struggled getting Istio and any kubernetes cluster setup.  The core of the issue is the Ingress gateway.  I'm having a lot of trouble getting anything setup that works like that.

minikube was eventually able to get past ImagePullBackoff by putting the SSL cert in the ~/.minikube directory (?details?)
but I could not get ingress working

asked for pointers on the Istio slack, a kind person pointed me to [How to install istio gateway onlocal kubernetes kind cluster](https://www.youtube.com/watch?v=6tEy9Rp__kw)

so I get kind installed, and it turns out that I can't get it past the self-signed cert problem for my local registry.sectorfour

but I'm wondering if 'the cluster' is still the old minikube one and I'm not even talking to the kind cluster..

I do know that the kind kubernetes cluster is getting TLS errors when trying to pull the image.


Find me in /home/meleneth/Documents/hiveware/collections/_posts/2024-04-30-setting-up-istio.markdown

[example link](http://example.org)

Jekyll also offers powerful support for code snippets:

{% highlight ruby %}
def print_hi(name)
  puts "Hi, setting up istio"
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
