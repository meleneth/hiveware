---
layout: post
title:  "alacritty"
date:   2024-07-16 20:51:51
categories: site
---

if your linux boxes don't have termcap entries for alacritty, you will need to install it in order for things like tmux or arrow keys to work correctly.

{% highlight bash %}
wget https://raw.githubusercontent.com/alacritty/alacritty/master/extra/alacritty.info
sudo tic -xe alacritty,alacritty-direct alacritty.info
{% endhighlight %}

# .alacritty.toml
{% highlight toml %}
# "C:\Program Files\Alacritty\alacritty.exe" --config-file c:\Users\melen\.alacritty.toml

working_directory = "C:/Users/melen"

[font]
normal = { family = "MesloLGS NF", style="Regular" }
size = 18
{% endhighlight %}

