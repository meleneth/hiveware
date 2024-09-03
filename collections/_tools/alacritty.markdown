---
layout: default
name: Alacritty
title:  OpenGL Terminal Emulator
description: check it out
---

[nerd font](https://github.com/romkatv/powerlevel10k?tab=readme-ov-file#meslo-nerd-font-patched-for-powerlevel10k)
[MesloLGS NF Regular.ttf](https://github.com/romkatv/powerlevel10k-media/raw/master/MesloLGS%20NF%20Regular.ttf)
[MesloLGS NS Bold.ttf](https://github.com/romkatv/powerlevel10k-media/raw/master/MesloLGS%20NF%20Bold.ttf)
[MesloLGS NS Italic.ttf](https://github.com/romkatv/powerlevel10k-media/raw/master/MesloLGS%20NF%20Italic.ttf)
[MesloLGS NS Bold Italic.ttf](https://github.com/romkatv/powerlevel10k-media/raw/master/MesloLGS%20NF%20Bold%20Italic.ttf)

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

