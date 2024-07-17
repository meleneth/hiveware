---
layout: post
title:  "tmux"
date:   2024-07-16 18:10:09
categories: site
---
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

