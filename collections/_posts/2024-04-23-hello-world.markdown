---
layout: post
title:  "hello world"
date:   2024-04-23 21:10:02
categories: site
---


Starting with alacritty setup,
then starting a new jekyll blog
and starting to use tmux

and recording the whole process



frustration
- copy functionality in alacrity is not working - use Ctrl+Shift+c after a mouse select

[TMUX cheatsheet](https://tmuxcheatsheet.com/)
tmux 
- ctrl-b c - new window

- ctrl-b n - next window
- ctrl-b " - split window vertical
- ctrl-b (uparrow) - make current pane bigger

{% highlight ruby %}

"C:\Program Files\Alacritty\alacritty.exe" --config-file c:\Users\melen\.alacritty.toml

group :jekyll_plugins do
  gem 'jekyll-graphviz'
end
{% endhighlight %}


So apparently I didn't get very far setting up the new NUC.
It has a debian based Xen Dom0, and a couple VM's on it.  It looks like flapjacks is the wannabe auth server and snapdragons is the 'production' server.

{% highlight shell %}
xen-create-image --hostname=flapjacks --memory=4gb --vcpus=2 --lvm=cybrain-vg --dhcp --pygrub --dist=bookworm

xen-create-image --hostname=snapdragons --memory=32gb --vcpus=8 --lvm=cybrain-vg --dhcp --pygrub --dist=bookworm --size=512gb
{% endhighlight %}

but that's all jumping way ahead.

The real question is - what am I doing here?

I am building a subscription based knowledge site, to teach how amazing modern software dev is.

Virtual machines, docker containers, services, and everything that goes into them are in scope.

I am recording each of these streams and chopping out bits to make episodes and clips out of.

I need to get microphone etc setup so I can be saying things into the stream.

We're planning on going very interactive with it.  Microservices + bot integrations should make for some entertaining possibilities.  Being able to run interactive stream games in real time is a possiblity.

I have a Raspberry Pi 4 cluster w/4x 8gig nodes.  None of that stuff is accessable via the internet, but that's fine - if I'm streaming from my house, everything is still local so it doesn't matter.  When things get bigger and I want to sell the ability for others to do these things, externalizing them is easy.

I wrote a custom tool to scaffold groups of services.  Seeing that through to it's natural conclusion will be very helpful in making things happen.

I am trying to make many small things, which requires getting good at making things at a faster rate.

Anything to achieve that goal is on the table.

Eventually I plan to steal Thor's blueprints for Pirate Software.  Somehow, I don't think he'll mind.

I never used tmux before starting this stream, so there are likely to be some growing pains.

so here we are at the machine setup.  This is a intel NUC, and has debian bookworm instaled with a couple virtual machines.

I need gitlab setup and running on it, since I want a space completely partitioned from my already setup infrastructure.

{% graphviz neato %}
digraph {
node [shape=circle, style=filled];
"MCP (cybrain)" -> "flapjacks"
"MCP (cybrain)" -> "snapdragons"
}
{% endgraphviz %}

speaking of existing infrastructure..
{% graphviz neato %}
digraph {
node [shape=circle, style=filled];
grid [label="grid\nVM Host"]
clu [label="clu\noldprod\nhand install"]
rinzler [label="rinzler\ndev"]
thinktank [label="thinktank\nprod\ndocker"]
tyreen [label="tyreen\db"]
"grid" -> "thinktank"
"grid" -> "rinzler"
"grid" -> "clu"
"grid" -> "tyreen"
}
{% endgraphviz %}

{% graphviz neato %}
digraph {
node [shape=circle, style=filled];
pillbox1 [label="pillbox1\nRaspberry Pi"]
pillbox2 [label="pillbox2\nRaspberry Pi"]
pillbox3 [label="pillbox3\nRaspberry Pi"]
pillbox4 [label="pillbox4\nRaspberry Pi"]
kubernetes -> pillbox1
kubernetes -> pillbox2
kubernetes -> pillbox3
kubernetes -> pillbox4
}
{% endgraphviz %}

So that means stealing everything I can from thinktank and getting the same setup on snapdragons

