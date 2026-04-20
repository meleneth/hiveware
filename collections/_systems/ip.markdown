---
layout: post
title:  "IP Addresses"
date:   2024-07-17 05:00:10
categories: site
---

IP Addresses is related to [Network Map]({{ "/practices/network-map/" | relative_url }})

We're (still!) using IPv4 for everything, so we're not going to talk IPv6 here.  In 2025.  Wtf.

IP addresses are how modern networks talk to each other.

In modern linux, 
{% highlight bash %}
ip addr
{% endhighlight %}
will show something like
{% highlight bash %}
    inet 172.16.0.204/24 brd 172.16.0.255 scope global dynamic enX0
{% endhighlight %}


in windows,
{% highlight bash %}
ipconfig
{% endhighlight %}

will show something like 
{% highlight bash %}
   IPv4 Address. . . . . . . . . . . : 172.16.0.207
   Subnet Mask . . . . . . . . . . . : 255.255.255.0
{% endhighlight %}


From this, we can see that an IPv4 address is 4 numbers, separated by periods.  This is known as a 'dotted quad'.  The subnet mask is also a dotted quad, and is used to determine if an IP you are trying to talk to is local, or needs to be sent to the gateway.

In the shown examples, the mask indicates that the 172.16.0 part of the address is the network, which leaves the last 0-255 range as my local addresses - anything that is outside that is some other network, which means traffic will be sent to the gateway, which will deal with getting the information to where it's going.

These are the defined private network ranges.  If you use these for your internal network, you're not going to conflict with existing internet addresses.

| CIDR Notation   | Range Start     | Range End       | Default Class | Total Addresses |
|----------------|------------------|------------------|----------------|---------------|
| `10.0.0.0/8`    | `10.0.0.0`       | `10.255.255.255` | Class A        | 16,777,216 |
| `172.16.0.0/12` | `172.16.0.0`     | `172.31.255.255` | Class B        | 1,048,576 |
| `192.168.0.0/16`| `192.168.0.0`    | `192.168.255.255`| Class C        | 65,536 |

