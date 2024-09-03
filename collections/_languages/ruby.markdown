---
layout: default
name: Ruby
title:  Scripting with a Strong Ecosystem
description: Ruby is beloved.  It has a large community and is constantly improving.
---

# blocks
The central essence of ruby is every ruby method has a default block argument.
{% highlight ruby %}
def amazing_thing(name)
  puts "Ladies and Gentlemen,"
  yield
  puts "Please Tip your Waiter"
end
amazing_thing() do 
  puts "Amazing Thing!"
end
#=> prints 'Ladies and Gentlemen', 'Amazing Thing!' and 'Please Tip your Waiter' to STDOUT.
{% endhighlight %}
# Koans
[EdgeCase Ruby Koans](https://www.rubykoans.com/)

# Exceptions

# Making Ruby Gems

# FSM's
[State Machines](https://github.com/state-machines/state_machines)

There are other FSM libraries in ruby, I happen to like this one.
This has the rather unique ability to redefine methods on state change, which can work very well.

# Async

# rspec

# standard.rb

# bundler

# Docker

# .gitlab-ci.yaml


Find me in /home/meleneth/Documents/hiveware/collections/_posts/2024-07-16-ruby.markdown

[example link](http://example.org)

Jekyll also offers powerful support for code snippets:

{% highlight ruby %}
def print_hi(name)
  puts "Hi, ruby"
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
