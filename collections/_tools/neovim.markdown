---
layout: post
title:  "neovim"
date:   2024-07-15 23:58:21
categories: site
---

[https://github.com/neovim/neovim/blob/master/INSTALL.md](neovim INSTALL.md)

I end up using the AppImage binary on my linux boxes, running from ~/bin 

{% highlight bash %}
curl -LO https://github.com/neovim/neovim/releases/latest/download/nvim.appimage
chmod u+x nvim.appimage
./nvim.appimage
{% endhighlight %}

I don't know enough about all the fancy neovim plugins, I just want as many batteries as possible so I can start learning what helps and what gets in the way.  If I have opinions later I can make changes, for now I'm using out of the box lazyvim.

[https://www.lazyvim.org/installation](lazyvim installation)

after installing lazyvim, make sure to run

{% highlight bash %}
:LazyHealth
{% endhighlight %}

to make sure the external integrations are good enough.

This sucks.  We need a setup for installing things we need

leader key
how do I find out what my leader key is?

apparently it's space, so space f f will open up telescope to fuzzy find files.  Neat.

[https://github.com/nvim-telescope/telescope.nvim](telescope)
{% highlight bash %}
:checkhealth telescope
{% endhighlight %}
