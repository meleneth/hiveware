---
layout: default
name: tmux
title:  screen with splits
description: tmux is a terminal multiplexer.
---
terminfo issues? see Alacritty

# Panes

| purpose | command |
| --- | --- |
| vertical split | c-b % |
| horizontal split | c-b " |
| switch pane | c-b arrow |
| close pane | c-d |

# Windows

| purpose | command |
| --- | --- |
| create new window | c-b c |
| next window | c-b n |
| previous window | c-b p |
| rename current window | c-b , |

# Sessions

| purpose | command |
| --- | --- |
| create new with name | tmux new -s somename |
| detach session | c-b d |
| list sessions | tmux ls |
| attach to session | tmux attach -t NUM |

