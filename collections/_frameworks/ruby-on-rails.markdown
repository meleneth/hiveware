---
layout: default
name: Ruby on Rails
title:  OG web framework
description: Ruby on Rails is the OG of web frameworks
---
Being able to quickly scaffold a project define tables and have a working prototype that can go directly to production is an incredible thing.

Migrations for DB Schemas, ORM support via ActiveRecord, and a huge community.  Many of the things that are considered 'matter of course' are only included because Rails showed off how good they are.

There some amazing things you can do with the template system (like say haml) but the real power comes from ActiveRecord and being able to build up powerful SQL queries via [ActiveRecord Associations](https://guides.rubyonrails.org/association_basics.html) and Arel.


Find me in /home/meleneth/Documents/hiveware/collections/_posts/2024-07-16-ruby-on-rails.markdown

[example link](http://example.org)

Jekyll also offers powerful support for code snippets:

{% highlight ruby %}
def print_hi(name)
  puts "Hi, Ruby on Rails"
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
