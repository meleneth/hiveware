---
layout: default
name: Sqlite
title:  Database as a File as a Library
description: a fast, capable SQL server for limited applications
---
SQLite is database in a file.  It is available as a library in most languages.
It's not great for multiuser access because any write blocks all reads, but there are a great many uses for this incredible SQL engine.

Often, sqlite will be the default driver for development purposes - Ruby on Rails, SQLalchemy are very common here.


{% highlight bash %}
sqlite3 mydatabase
{% endhighlight %}
