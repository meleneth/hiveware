---
layout: post
title: "CMake and building Modern C++ codebases"
date: 2025-08-23 11:59:45
categories: site
---
# Let's talk about building software
We'll use these source files to talk about, nothing too crazy just 2 cpp files and one hpp file.

main.cpp
{% highlight c++ %}
# include<stdio.h>
# include "secondary.hpp"

int main(int argc, char **argv)
{
    printf("Hello, World!\n");
    foo(1);
    return 0;
}
{% endhighlight %}

secondary.hpp
{% highlight c++ %}
# pragma once
# include<stdio.h>

int foo(int bar);
{% endhighlight %}
secondary.cpp
{% highlight c++ %}
# include<stdio.h>

int foo(int bar) {
    printf("FOO(%d)\n", bar);
    return 1;
}
{% endhighlight %}

# Making Executables
In order to turn these files into something directly executable, we need to run the compiler on the .cpp files to produce an executable.
{% highlight shell %}
g++ main.cpp secondary.cpp
{% endhighlight %}

This defaults to creating a file named a.out, and compiles both .cpp files every time.  These are small, it takes less than 1/10 of a second, declare victory and go home.

But it doesn't scale.  As more files are added, compile times will get longer, and you'll pay for the entire compile of the codebase every time you run the compiler.  As more files are added, the more it slows down - and the fewer changes you'll be able to make because as the dev loop slows down the changes get bigger.

# A quick detour through compiler and linker flags

The above example was the simple case - it did the compile and link in one step.  The compiler turns the source code into binary objects, and the linker combines the binary objects into the final executable.

Object files have a .o extension.  If the .cpp and the .hpp files that .cpp uses have not changed, the resulting .o file will not change, meaning it's a waste of time to re-create it.

{% highlight shell %}
g++ -c main.cpp
g++ -c secondary.cpp
{% endhighlight %}

Will run just the compile phase on the two files, and create main.o and secondary.o

{% highlight shell %}
g++ -o some_program main.o secondary.o
{% endhighlight %}

Will run the linker (which is actually a program named ld, but g++ knows how to run it) and produce a file named some\_program that is runnable in the same way a.out is.  In Windows, these would be named a.out.exe or some\_program.exe

# What has Come Before - Build Scripts, Makefiles, and Autotools

The software building envrionment used to be incredibly diverse.  There were many more compilers - whatever cc happened to come with your operating system, Borland, Watcom, gcc, clang, visual studio, there were a lot of compilers.  And a lot more platforms.  Solaris, BSD, HP/UX, Irix, dos, windows 95, windows NT, linux, there were a lot.  And they all needed their own compiler flags, and supported different libraries.

Back in the olden times, building software was tricky. You would download the tarball, extract it, and then wonder how to get it to compile on your system. Getting the flags needed to be able to compile it was difficult - involving editing files to make configuration changes.  Eventuall autotools became popular and configure scripts entered into it.  They had their own issues, but things were rapidly becoming better for users.  Devs had to wrestle the complexity of Autoconf, which eventually became too much so Cmake was invented.

# Building a project which uses Cmake

{% highlight shell %}
mkdir build
cd build
cmake ..
cmake --build .
{% endhighlight %}

# CMake and the src layout

# Code as a Library

# Multiple Executables - Your program vs your test executable

# Dependencies - using external libraries w/CPM
