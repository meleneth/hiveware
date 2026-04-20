---
layout: post
title:  "DHCP"
date:   2024-07-17 05:00:10
categories: site
---

DHCP is related to [Network Map]({{ "/practices/network-map/" | relative_url }}) and [IP Addresses]({{ "/systems/ip" | relative_url }})

Let's start with the basics.  The network card in your computer has an ARP address - this is a way to uniquely identify your hardware on the local LAN.  This is a series of 6 pairs of hexadecimal digits, and is commonly written like 00:11:32:aa:bb:cc

In the general case, these must be unique on the local LAN - this is how your switch or router knows which computer to send network info to.  You can also have multiple ARP addresses if you are doing tricks with virtual adapaters, and you can also override the hardware default ARP address.

To see ARP addresses of computers you have talked to recently, 

on windows
{% highlight bash %}
arp -a
{% endhighlight %}

on linux
{% highlight bash %}
/sbin/arp -a
{% endhighlight %}

Doing a broadcast ping to pre-load your ARP cache before running those commands may be useful.

