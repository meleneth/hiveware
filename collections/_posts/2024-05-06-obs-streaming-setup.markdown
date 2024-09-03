---
layout: post
title:  "OBS streaming setup"
date:   2024-05-06 18:02:34
categories: site
---
Building Blocks: 
- Animation -> Move Plugin
- Masking -> (Advanced Masks)
- Blur -> Composite Blur
- Edge Detection (SGS)
- Noise
- Extras (ShaderFilter)
- also Advanced Scene Switcher
- and scene tree view
{% highlight powershell %}
Get-ChildItem '.' -Filter *.zip | Expand-Archive -DestinationPath "." -Force
{% endhighlight %}

Cute, but most of these are available as windows installers now so just use those and relax

[move plugin](https://obsproject.com/forum/resources/move.913/)
[advanced masks](https://obsproject.com/forum/resources/advanced-masks.1856/)
[composite blur](https://obsproject.com/forum/resources/composite-blur.1780/)
[stroke glow shadow](https://obsproject.com/forum/resources/stroke-glow-shadow.1800/)
[noise](https://obsproject.com/forum/resources/noise.1916/)
[shaderfilter](https://obsproject.com/forum/resources/obs-shaderfilter.1736/)
[advanced scene switcher](https://obsproject.com/forum/resources/advanced-scene-switcher.395/)
[scene tree folder](https://obsproject.com/forum/resources/scene-tree-folder-plugin-for-obs-studio.1500/)

Now let's get started!  Make sure to enable the 'Scene Transitions' Dock by selecting it in the Docks menu.

First, make a scene for your camera.  I name this "[Bits] FaceCam" because this mostly exists to be used from other scenes.

If your main thing is screen sharing so people can see your screen, add a scene called "[Scene] Main" and add a desktop capture source.  Add a second source as a scene, and select "[Bits] FaceCam".  You can move it and scale it as you wish.

Now for some rounded corners!  Go to the "[Bits] FaceCam" scene and add a Advanced Masks filter.  Change the size and the adjust the corner radius.

Now let's add a "[Scene] JustChatting" scene.  Add a source of the "[Bits] FaceCam" scene, but this time leave it full screen.

Now for the exciting bit - the Move plugin.   Go to the "[Scene] JustChatting" scene, then click the + at the bottom of the scene transitions and select Move.