---
layout: post
title: "windev rebuild"
date: 2025-12-03 16:14:44
categories: site
---

Whelp, time to rebuild my windows dev box.

Nothing catastrophic, it just needs a blow-out since I was off this machine for 6 months.

I'm letting chatgpt walk me through it. In theory I would like everything to be installed via chocolatey or winget, but the lag on things being packaged and updateability has stopped me so far.

so I just uninstalled all my programming languages (ruby, python, node).

I'm about to uninstall mingw, but it says it's going to delete my entire directory so first, I'm going to commit and push my active branch on the only dirty project there.

Ok. Did that. Started with an [alacritty](https://github.com/alacritty/alacritty/releases) install, probably complete nothingburger but start as you mean to go on.

Moving on to [Git](https://git-scm.com/install/windows).

now python. they are moving to an installer managed thing, so

{% highlight shell %}
winget install 9NQ7512CXL7T
{% endhighlight %}

with that installed, we have the py command and madness ensues. (i.e. I don't know, seems good?)

so now neovim. Going with chocolatey for this one for whatever reason, so

{% highlight shell %}
choco update chocolatey -y
choco install neovim -y
{% endhighlight %}

it's still complaining about SHADA something.

{% highlight shell %}
Remove-Item "$env:LOCALAPPDATA\nvim-data\shada\main.shada" -Force -ErrorAction SilentlyContinue
{% endhighlight %}

cleared that right up.

I need ucrt mingw, and I need it in a box.

[MSYS2 installer](https://msys2.org)

{% highlight shell %}
pacman -Syu

pacman -Syu
pacman -S \
 mingw-w64-ucrt-x86_64-gcc \
 mingw-w64-ucrt-x86_64-clang \
 mingw-w64-ucrt-x86_64-cmake \
 mingw-w64-ucrt-x86_64-ninja \
 mingw-w64-ucrt-x86_64-pkgconf \
 mingw-w64-ucrt-x86_64-gdb \
 make
{% endhighlight %}
