---
name: Alacritty
title:  OpenGL Terminal Emulator
description: check it out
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

