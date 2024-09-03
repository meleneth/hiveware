---
layout: default
name: Typescript
title:  Javascript + types
description: Surprisingly good
---
Typescript is just javascript, but it can provide enhanced editing feedback via carefully crafted type declarations.

# Declaring Types
It is typical in a Typescript project to have a file named 'types.ts' that contains your type definitions.

{% highlight typescript %}
export type Field = {
  name: string
  type: string
}

export type Type = {
  name: string
  type: string
  fields: Field[]
}

export type Variable = {
  name: string
  type: string
  value: string | number | null
}
{% endhighlight %}


# Type Checking
# Prettifier
# Vue.js
# Machina.js
