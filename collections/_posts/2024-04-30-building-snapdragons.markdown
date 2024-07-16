---
layout: post
title:  "building snapdragons"
date:   2024-04-30 03:31:02
categories: site
---
Well, I completely hosed my setup.

so now I need to build the entire VM server from scratch
and I forgot to even keep my build scripts and files.

Oh well, it wasn't working anyways.

hoping to skip minikube and microk8s this time, since I've been told I can make it work via kind

so here's setup instructions for the main VM server.

We need:
docker, terraform, node, ruby, python, neovim, duf, ncdu, build-essential, zlib1g-dev, lazydocker, k9s, curl, wget, the_silver_searcher, oh-my-zsh, zsh, sudo, mcfly, git, powerline10k

I'm installing all this stuff on debian 12 bookworm

we start with OS packages:
{% highlight shell %}
apt-get update
apt-get install duf ncdu build-essential wget curl zsh sudo silversearcher-ag git pkg-config zlib1g-dev libsqlite3-dev libssl-dev libbz2-dev uuid-dev libreadline-dev libgdbm-dev liblzma-dev tcl-dev libffi-dev fd-find lsb-release htop lsof
{% endhighlight %}
and then add my user, add it to sudoers, and change my shell to zsh
{% highlight shell %}
adduser meleneth
EDITOR=vi visudo
su - meleneth
chsh /bin/zsh
{% endhighlight %}
now ssh'd in as my user, it's time to setup oh-my-zsh
{% highlight shell %}
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
{% endhighlight %}
and powerline10k
{% highlight shell %}
git clone --depth=1 https://github.com/romkatv/powerlevel10k.git ~/powerlevel10k
echo 'source ~/powerlevel10k/powerlevel10k.zsh-theme' >>~/.zshrc
{% endhighlight %}
change ZSH_THEME to be "powerlevel10k/powerlevel10k" in ~/.zshrc then re-login to do the powerlevel10k setup

now we need neovim.  Add ~/bin to your PATH variable by editing .zshrc again, then

{% highlight shell %}
wget https://github.com/neovim/neovim/releases/download/v0.9.5/nvim-linux64.tar.gz
mkdir bin
cd bin
tar -xvzf ../nvim-linux64.tar.gz
ln -s $HOME/bin/nvim-linux64/bin/nvim
{% endhighlight %}

then I copied my init.lua to ~/.config/nvim/init.lua

neovim will be a bit grumpy until language runtimes are installed, so let's start with node via nvm

{% highlight shell %}
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.7/install.sh | bash
# relog
nvm install --lts
npm install neovim
{% endhighlight %}

and now Python via pyenv

{% highlight shell %}
curl https://pyenv.run | bash
# relog
pyenv install 3.12.3
pyenv global 3.12.3
pip install neovim
{% endhighlight %}

uncomment the export LANG=en_US.UTF-8 in ~/.zshrc

working our way through :checkhealth in neovim, we need tree-sitter

{% highlight shell %}
npm install tree-sitter-cli -g
npm install neovim -g
{% endhighlight %}

and now RVM / ruby
{% highlight shell %}
gpg --keyserver keyserver.ubuntu.com --recv-keys 409B6B1796C275462A1703113804BB82D39DC0E3 7D2BAF1CF37B13E2069D6956105BD0E739499BDB
\curl -sSL https://get.rvm.io 
# relog
rvm install 3.3.1
gem install neovim
{% endhighlight %}
and ripgrep
{% highlight shell %}
curl -LO https://github.com/BurntSushi/ripgrep/releases/download/13.0.0/ripgrep_13.0.0_amd64.deb
sudo dpkg -i ripgrep_13.0.0_amd64.deb
{% endhighlight %}

{% highlight shell %}
cpanm -n Neovim::Ext
{% endhighlight %}

Now it's time to get docker going
{% highlight shell %}

# Add Docker's official GPG key:
sudo apt-get update
sudo apt-get install ca-certificates curl
sudo install -m 0755 -d /etc/apt/keyrings
sudo curl -fsSL https://download.docker.com/linux/debian/gpg -o /etc/apt/keyrings/docker.asc
sudo chmod a+r /etc/apt/keyrings/docker.asc

# Add the repository to Apt sources:

echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.asc] https://download.docker.com/linux/debian $(. /etc/os-release && echo "$VERSION_CODENAME") stable" | sudo tee /etc/apt/sources.list.d/docker.list > /dev/null
sudo apt-get update
{% endhighlight %}

and actually install docker

{% highlight shell %}
sudo apt-get install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
{% endhighlight %}

then add my user to the docker group and relog


Find me in /home/meleneth/Documents/hiveware/collections/_posts/2024-04-30-building-snapdragons.markdown

[example link](http://example.org)

Jekyll also offers powerful support for code snippets:

{% highlight ruby %}
def print_hi(name)
  puts "Hi, building snapdragons"
end
print_hi('Tom')
#=> prints 'Hi, Tom' to STDOUT.
{% endhighlight %}

and graphviz visualizations:

{% graphviz neato %}
digraph {
node [shape=circle, style=filled];
Kafka      -> "Service Mesh"
GraphQL    -> "Service Mesh"
WebServer1 -> "Service Mesh"
WebServer2 -> "Service Mesh"
WebServer3 -> "Service Mesh"
}
{% endgraphviz %}
