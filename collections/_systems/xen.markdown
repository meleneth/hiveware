---
layout: default
name: Xen
title:  VM Hypervisor
description: Installing and using Xen for peace of mind and resource management
---
# VM Overhead
Virtualization means there is some slowdown in running programs.  This is pretty minimal nowadays, but benchmark your solution and find out if you are OK paying the price for ease of management.
# LVM
LVM is like virtualization for your hard disk partitions.  It is a flexible, capable system that lets you pull crazy tricks like move physical drives of filesystems with no downtime.
# Filesystem Considerations
EFI boot is better.  Partition with GPT, you can have a lot of partitions.  One EFI partition, one linux ext4 for / on Domain-0, and one linux swap for Domain-0, and the rest of the disk a LVM partition.  The guest OS's will all be on the LVM partition, but don't worry about creating space for the machines just yet.
# Domain-0
# making new VM's
# removing old VM's

Find me in /home/meleneth/Documents/hiveware/collections/_posts/2024-07-16-xen.markdown

[example link](http://example.org)

Jekyll also offers powerful support for code snippets:

{% highlight ruby %}
def print_hi(name)
  puts "Hi, xen"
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
