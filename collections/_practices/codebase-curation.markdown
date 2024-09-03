---
layout: default
title:  "Codebase Curation"
date:   2024-07-26 08:47:58
categories: site
---
Your codebase is going to be with you a long time, so treat it with respect.

Do not check artifacts that can be rebuilt into source control.

use .gitignore to stop files from getting into the repo in the first place.

[GitHub collection of .gitignore files](https://github.com/github/gitignore)

The best codebases will have ci/cd setup to build on every merge and block merges on failed builds.

Direct updates to the main branch are dis-allowed, everything must come through a pull request.

Linting and formatting should be part of the git process.  If you have to use --no-verify constantly, you're doing it wrong.

Every codebase should have a README.md

Try to use a tool to extract documentation embedded in your source code.  Doxygen, Rubydoc, sphinx, use whatever is typical for your ecosystem.
