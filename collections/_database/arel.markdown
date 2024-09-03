---
layout: default
name: ARel
title:  Relational Algebra for ruby
description: Build complicated SQL via ruby objects
---

Relational Algebra for ruby

complicated queries can be easier to maintain if they are built up from smaller, easier to understand pieces.

This is where arel comes in.  You can build a query out of objects, and your query will be valid at each step of construction.  (They call it closure under composition)

[arel official location](https://github.com/rails/rails/tree/main/activerecord/lib/arel)
[documentation](https://www.rubydoc.info/gems/arel)

This one is going to take some research, apparently the docs are gone and they are wanting to re-work the API.

That just means writing some tests to make sure the SQL generated is the same even after upgrades, when I have some complicated things implemented.  Getting some CTE queries going in AREL implementations would be nice, as well as the no-store-nulls large data tables.

I should publish them as a public arel demo, because they are pretty.
