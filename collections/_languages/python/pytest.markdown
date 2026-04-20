---
layout: post
name: Python
title:  Scripting with a Strong Ecosystem
language: python
description: Python is strong.  It has a large community and is constantly improving.
---

# Virtual Environments


# Koans
[Greg Malcom's Python Koans](https://github.com/gregmalcolm/python_koans)
Designed as curated set of failing tests that will lead you through a bunch of exercises in Python.
Completely amazing, I usually end up doing these again whenever I come back to Python after a vacation.  I recently did this, and the first 39% took 3 hours, probably 2 and a half if I wasn't distracted (I did them live on stream)
# Making Python Packages
Making and publishing packages are 2 different things.  Making packages should be done constantly, you can publish them public or private as appropriate.

pyproject.toml
{% highlight toml %}
[build-system]
requires = ["hatchling"]
build-backend = "hatchling.build"

[project]
name = "cnegng"
version = "0.0.1"
authors = [
  { name="Meleneth", email="meleneth@gmail.com" }
]
description = "Prototype some systems for cnecomicz's Gold & Gallows"
readme = "README.md"
requires-python = ">=3.8"
classifiers = [
    "Programming Language :: Python :: 3",
    "License :: OSI Approved :: MIT License",
    "Operating System :: OS Independent",
]
dependencies = [
  "black",
  "flexmock",
  "pylint",
  "pytest",
  "pytest-cov",
  "python-statemachine",
  "sphinx"
]

[template.plugins.default]
src-layout = true

[project.urls]
Homepage = "https://github.com/meleneth/cnegng"
Issues = "https://github.com/meleneth/cnegng/issues"

[tool.hatch.build.targets.wheel]
packages = ["src/cnegng"]

[project.scripts]
cnegng = "cnegng.main:main"

[tool.pytest.ini_options]
addopts = [
    "--import-mode=importlib",
]
{% endhighlight %}

This is actually somewhat of a bad example - dev dependancies belong in requirements.txt, not in the pyproject.toml
# FSM's
[Python StateMachine](https://python-statemachine.readthedocs.io/en/latest/readme.html)
Conditional transitions via guards and validators can lead to some very concise definitions.

# Async
# pytest
# pylint
# black
# .gitlab-ci.yaml
# SQLAlchemy
# Jupyter Notebooks
# PyGame
