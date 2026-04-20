---
layout: post
title:  "Datawires Resurrection"
date:   2025-07-02 14:07:13
categories: site
---

Alright, Datawires has been dead long enough, time to resurrect it.

The core issue is Datawires was a Vue 2.x app with the old datastore and implemented in coffeescript and pug.

Nowadays typescript, pinia, and Vue 3.x are the rule of the day.  So flatline and reboot it is.

The last active branch appears to be tailwind, so we'll use that to pull pieces back in

making the resurrection branch and removing all existing files.  Here we go.

# Some Time Later

So the initial resurrect of the first DataView widget is done - DataText is being rendered via pure data structure config.

This ended up being somewhat tricky, since the old trick of dynamic require isn't a thing anymore.  We were using that trick before to solve the circular import problem - widgets would include the central widget renderer to be able to render children, which would include the widgets to be able to render them.

With require being dead, we switched to a self-registration system.  

... uhoh.  Something happened to snapdragons, the connection closed on everything connected to it.

That's somewhat annoying, since it's headless.  Looks like we're pivoting to see what that is.  The machine itself is on my desk, it's a late model Intel NUC - Skull Canyon something.  I see the light on, so let's hook the HDMI up and see whats going on.

hmm.  This might be serious.  Can't get any video output over HDMI.  Going to dig the box out and hook it up to the USB-C monitor.  it looks dead dead, the light comes on but my keyboard doesn't light up when I plug it in.

Well, at least the power button turns it off, that's the only good sign I've seen so far.

What makes me most cross is if it went down, I'll have to re-pull the solve for datawires from chatgpt.  I think that's the only thing that wasn't commited, but I'll be sad if I lost another machine.

What ever happend to spend money get quality anyways.

Alright then.  It was starting up, but it didn't have the IP address assigned to something reasonable and Xen vm's weren't starting at boot.  *rolleyes* Bad sysadmin.  No cookie.  Did the OS updates, things seem fine now.  It did seem unhappy with the network being plugged into the second port, but perked right up after I switched network ports.  I should check to see if the usb-c monitor works now, but I really don't care.  Added the entry in DHCP for the machine, setup name resolution in the DNS server, and set snapdragons to run on boot.  Moving on.

So now we can get back to Datawires.  Meh.

# Back to the Thing we're Talking About









Jekyll also offers powerful support for code snippets:

{% highlight ruby %}
def print_hi(name)
  puts "Hi, Datawires Resurrection"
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
