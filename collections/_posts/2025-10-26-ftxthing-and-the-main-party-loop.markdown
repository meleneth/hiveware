---
layout: post
title: "ftxthing and the main party loop"
date: 2025-10-26 16:49:07
categories: site
---

Find me in /home/meleneth/Documents/hiveware/collections/\_posts/2025-10-26-ftxthing-and-the-main-party-loop.markdown

[example link](http://example.org)

Jekyll also offers powerful support for code snippets:

{% highlight ruby %}
def print_hi(name)
puts "Hi, ftxthing and the main party loop"
end
print_hi('Tom')

# => prints 'Hi, Tom' to STDOUT

{% endhighlight %}

and graphviz visualizations:

{% graphviz neato %}
digraph {
node [shape=circle, style=filled];
Grandcentral -> main_loop

Grandcentral -> Account
Account -> Party

AppContext -> Console
AppContext -> enttRegistry
AppContext -> RandomHub

PartyLoop
Encounter

}
{% endgraphviz %}

{% graphviz neato %}
digraph {
node [shape=circle, style=filled];
AppContext -> FancyLog_log
AppContext -> registry_registry
AppContext -> RandomHub_rng
}
{% endgraphviz %}
