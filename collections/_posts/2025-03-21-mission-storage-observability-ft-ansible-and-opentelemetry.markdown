---
layout: post
title:  "Mission 01: Storage Observability ft. Ansible and OpenTelemetry"
date:   2025-03-21 01:07:25
categories: site
---

Let's get this party started right

So I was riffing with Friend Computer on how to start this project, and I realized my hoemlab has a problem:  my root fs on my Xen server is too small.
It's 8 gigabytes.  This made a lot of sense when it was on a 64 gig SSD, but it's on a 4TB NVMe drive now.

The next mission will be to fix this problem, but first I want to have pretty graphs generated - so it's time to get observability into my storage.

I've been playing with OpenTelemetry in a demo flask app recently, I'm going to re-use that setup for now instead of doing a proper installation, that will come in a future mission.

For now, I have a Prometheus and Grafana setup in a local docker compose that will serve as long as I have endpoints on the server.

My main Xen server is a machine I used to call Fortress.  That identity doesn't exist anymore.

Nowadays, the dom0 is called grid.sectorfour

{% graphviz dot %}
digraph grid_hardware_full {
  node [shape=box, style=filled, fillcolor=lightgrey]
  rankdir=LR;
  fontsize=10;

  // Compute section
  CPU [label="AMD Ryzen 7 5800X\n16 cores / 16 threads"]
  RAM [label="128 GB DDR4 @ 3600 MT/s\n4 x 32GB"]
  CPU -> RAM [style=invis]
  {rank = same; CPU; RAM; VG0;}

  // Storage cluster
  subgraph cluster_storage {
    label="Storage Devices"
    style=dashed;
    color=grey;

    nvme0n1 [label="nvme0n1\n3.6TB NVMe\n(system volumes)", fillcolor=lightyellow]
    nvme0n1p4 [label="nvme0n1p4\n921.7G partition\nVG0 physical volume", fillcolor=lightyellow]
    nvme0n1 -> nvme0n1p4 [arrowhead=none, style=dotted]

    sdb [label="sdb\n7.3TB HDD\nVG2"]
    sdc [label="sdc\n3.6TB HDD\nVG1"]
    sde [label="sde\n186GB SSD\nIntel"]
    sda [label="sda\n7.3TB HDD"]
    sdd [label="sdd\n7.3TB HDD\nVG3"]

    nvme0n1 -> sdb [style=invis]
    sdb -> sdc [style=invis]
    sde -> sda [style=invis]
    sda -> sdd [style=invis]
    {rank = same; nvme0n1; sde;}
    {rank = same; sdb; sda;}
    {rank = same; sdc; sdd;}
  }

  VG0 [label="VG0\n(System Volumes)", shape=ellipse, fillcolor=lightblue]
  CPU -> VG0 [lhead=cluster_storage, arrowhead=normal, color=black, style=bold]

  // VG0 volumes block
  subgraph cluster_vg0 {
    label="VG0 Logical Volumes"
    style=dotted;
    color=darkgreen;
    vg0_anchor [label="", shape=point, width=0.01, height=0.01, style=invis]
    mcp [label="mcp (8G + swap)"]
    dumont [label="dumont (8G + swap)"]
    clu [label="clu (96G + swap)"]
    rinzler [label="rinzler (116G + swap)"]
    lightcycles [label="lightcycles (20G + swap)"]
    maverick [label="maverick (8G)"]
    lab [label="lab.sectorfour (16G + swap)"]
    gg [label="gg.sectorfour (32G + swap)"]
    tyreen [label="tyreen (32G + swap)"]
    nexus [label="nexus (64G + swap)"]
    thinktank [label="thinktank (256G + swap)"]

    // Invisible edges for grid layout
    mcp -> maverick [style=invis]
    dumont -> lab [style=invis]
    clu -> gg [style=invis]
    rinzler -> tyreen [style=invis]
    lightcycles -> nexus [style=invis]
    nexus -> thinktank [style=invis]
  }

  VG0 -> vg0_anchor
  nvme0n1p4 -> VG0 [arrowhead=normal, style=bold]

}
{% endgraphviz %}


but first, a word about tmux. 

I want to edit this article and have the jekyll window be the only terminal connection to that machine and run jekyll serve in the background in a tmux window and have this page open in neovim

SO.

{% highlight bash %}
tmux new -s jekyll

bundle exec jekyll serve --host 0.0.0.0 -P 4002
{% endhighlight %}

to open a new window:
ctrl-b c

to switch to the next window:
ctrl-b n

back to action.


### Before We Could Begin: Setting Up the Control Node

Before pushing observability configs to dom0, we needed a reliable Ansible control environment on `rinzler`.  
We used `pyenv` and `pyenv-virtualenv` to avoid messing with system Python, lock versions, and keep things reproducible.

#### Installing `pyenv` and preparing the Ansible runner environment:

{% highlight bash %}
# Install pyenv and pyenv-virtualenv
curl https://pyenv.run | bash

# Add all 4 lines to your shell config (e.g., ~/.zshrc or ~/.bashrc)

export PATH="$HOME/.pyenv/bin:$PATH"

eval "$(pyenv init --path)"
eval "$(pyenv init -)"
eval "$(pyenv virtualenv-init -)"



# Reload your shell
exec "$SHELL"


# Install a stable Python version
pyenv install 3.11.9

# Create a virtualenv dedicated for Ansible use
pyenv virtualenv 3.11.9 ansible-runner
pyenv activate ansible-runner

# Upgrade tooling inside the virtualenv
pip install --upgrade pip
pip install ansible ansible-lint molecule\[docker\] yamllint pre-commit docker
{% endhighlight %}

#### Verifying the environment:

{% highlight bash %}
ansible --version
molecule --version
{% endhighlight %}

alright.  After deleting an old /usr/local/bin/ansible, both version commands respond with something reasonable.

<h3>Mission 1: Live Run Checklist</h3>

<p>Before running the playbook against dom0, verify each of these steps:</p>

<ul>
  <li><input type="checkbox" id="check-ssh"> SSH access from <code>rinzler</code> to <code>dom0</code> confirmed</li>
  <li><input type="checkbox" id="check-pyenv"> pyenv environment active (<code>ansible-runner</code>)</li>
  <li><input type="checkbox" id="check-ansible-ver"> Ansible version verified</li>
  <li><input type="checkbox" id="check-molecule"> Molecule tests pass locally</li>
  <li><input type="checkbox" id="check-inventory"> <code>inventory</code> file created and reviewed</li>
</ul>

<p><strong>Test connectivity:</strong></p>
<pre><code>ansible -i inventory dom0 -m ping</code></pre>

<ul>
  <li><input type="checkbox" id="check-ping"> Successful ping response from dom0</li>
</ul>

<p><strong>Dry run the playbook:</strong></p>
<pre><code>ansible-playbook -i inventory site.yml --check</code></pre>

<ul>
  <li><input type="checkbox" id="check-dryrun"> Confirm no major changes or errors</li>
</ul>

<p><strong>Live run:</strong></p>
<pre><code>ansible-playbook -i inventory site.yml</code></pre>

<ul>
  <li><input type="checkbox" id="check-live-run"> Playbook completed without fatal errors</li>
  <li><input type="checkbox" id="check-script"> <code>/usr/local/bin/disk_inode_check.sh</code> present and executable on dom0</li>
  <li><input type="checkbox" id="check-cron"> Cron job installed and visible (<code>crontab -l</code>)</li>
  <li><input type="checkbox" id="check-exporter"> Node exporter running</li>
  <li><input type="checkbox" id="check-prometheus"> Prometheus sees dom0 in targets list</li>
 <li><input type="checkbox" id="check-grafana"> Alerts visible in Grafana panel</li>
</ul>


## Sidebar: Why We Don’t Reinvent the Wheel

Troubleshooter rule #47: *Overengineering is for novel challenges, not solved problems.*  
We almost rolled our own exporter installer. Then remembered: community roles exist.  
Lesson learned. We used `community.prometheus.node_exporter` with version `latest`.  

**Build where it’s art. Reuse where it’s plumbing.**



## Future Missions
- Add alert rules
- Add Grafana dashboards
- Push metrics visualizations to Hiveware articles
- Explore `blackbox_exporter` and `process_exporter` for advanced service monitoring

## Mission Debrief
It took longer than it should have, but the lesson’s logged.  
Next time: start by asking if the community already solved it.


## ugh, this was horrible.

{% highlight bash %}
ssh-copy-id meleneth@grid.sectorfour
{% endhighlight %}

Makefile
{% highlight make %}
.PHONY: install test dry-run run lint

# Install dependencies from requirements.yml
install:
        ansible-galaxy collection install prometheus.prometheus

# Dry-run the playbook against inventory
dry-run:
        ansible-playbook -i inventory site.yml --check --diff --ask-become-pass

# Actually run the playbook
run:
        ansible-playbook -i inventory site.yml --ask-become-pass

# Lint everything
lint:
        ansible-lint site
        yamllint .
{% endhighlight %}

Inventory
{% highlight inventory %}
[hosts]
grid.sectorfour ansible_become=true
{% endhighlight %}

site.yml
{% highlight yaml %}
---
- name: Install monitoring agents on hosts
  hosts: all
  become: true
  roles:
    - role: prometheus.prometheus.node_exporter
      vars:
        node_exporter_version: "latest"
        node_exporter_web_listen_address: "0.0.0.0:9100"
        node_exporter_enabled_collectors:
          - filesystem
          - meminfo
          - cpu
          - loadavg
{% endhighlight %}


We ended up importing dashboard 1860 and 11074 for single host and multihost versions of the dashboards.

We also found the limits of the tiny room we were in as far as using chatgpt as a coding companion.


<script>
document.addEventListener("DOMContentLoaded", function () {
  const checkboxes = document.querySelectorAll("input[type=checkbox]");
  checkboxes.forEach((box) => {
    const saved = localStorage.getItem(box.id);
    if (saved === "true") box.checked = true;

    box.addEventListener("change", function () {
      localStorage.setItem(box.id, box.checked);

    });
  });
});
</script>

