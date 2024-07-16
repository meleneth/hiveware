---
layout: post
title:  "gitlab installation"
date:   2024-04-23 22:57:17
categories: site
---
This is successful when:
I can use the gitlab installation on snapdragons, including gitlab CI

First thing to notice, is that to get this working well a dedicated IP address is required.

Now that we're here, we need to figure out naming.

I have an existing local network defined, sectorfour.

It would be annoying to change that at this stage, and I want everything to resolve locally so.

The foot is going down.  So now I need to assign IP addresses


| Host Name    | Reason         | IP Address       | MAC Address  | Hardware Host |
|--------------|----------------|------------------|--------------|---------------|
| mcp          | cybrain dom0   | 172.16.0.2       | [Clu MAC]         | cybrain |
| snapdragons  | creche prod    | 172.16.0.17      | 00:16:3E:2F:BF:0C | cybrain |
| gitlab       | creche gitlab  | 172.16.0.18      | 00:16:3E:2F:BF:0D | cybrain |
| flapjacks    | LDAP server    | 172.16.0.16      | 00:16:3E:3B:D7:C5 |cybrain |
| clu          | oldprod        | 172.16.0.4       | [Clu MAC]         | grid |
| grid         | grid dom0      | 172.16.0.1       | [Grid MAC]        | grid |
| thinktank    | production     | 172.16.0.20      | [Thinktank MAC]   | grid |
| tyreen       | database       | 172.16.0.11      | [Tyreen MAC]      | grid |
| rinzler      | dev            | 172.16.0.10      | [Rinzler MAC]     | grid |

Got stuck for a bit not being able to configure the router.  I remember the password (and the username!) now.

So at this point, I have flapjacks and snapdragons now configured for the correct IP address.
I also added a MAC entry on the router for gitlab, which is a second interface that is not configured yet on snapdragons - so that gitlab can listen on the SSH port and be happy.

But that's straightforward, so now that I'm past my technical blocker I have to switch long enough to fix the current stream problem - no camera.  Luckily, I have the worst webcam I own located and ready to plug in.

That was pretty simple, adding the crop modifier to the input was just easy enough to be doable.  Going to need to check into that more in depth later.

So, now to add the second interface to snapdragons and reboot mcp so everyone gets the right address

Adding a second interface in snapdragons.cfg on cybrain:/etc/xen/snapdragons.cfg

{% highlight yaml %}
vif         = [ 'mac=00:16:3E:2F:BF:0C', 'mac=00:16:3E:2F:BF:0D' ]
{% endhighlight %}

and then adding a couple of lines on snapdragons:/etc/network/interfaces

{% highlight interfaces %}
auto enX1
iface enX1 inet dhcp
{% endhighlight %}

and then restart networking on snapdragons
{% highlight shell %}
sudo /etc/init.d/networking restart
{% endhighlight %}

now, we should be able to ping all the hosts:
{% highlight shell %}
for i in mcp cybrain flapjacks snapdragons gitlab; do ping $i ; done
{% endhighlight %}

ok.  all the hosts are up, but none of the services are.
This is where I need to make a decision.

flapjacks and snapdragon's roles are not set in stone.
so I think the new thing is:
snapdragon is the prod server.  

flapjacks is the dev box.  This is where I run terraform from.

What is the single-node kubernetes cluster solution?  I need that.

but even that is a distraction.

The now: terraform from flapjacks doing an apt-get update ; apt-get upgrade on snapdragons









Find me in /home/meleneth/Documents/hiveware/collections/_posts/2024-04-23-gitlab-installation.markdown

[example link](http://example.org)

Jekyll also offers powerful support for code snippets:

{% highlight ruby %}
def print_hi(name)
  puts "Hi, gitlab installation"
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
