# Overview

For this project I was working on expanding my understanding of different programming paradigms beyond the imperative and object-oriented styles I am most familiar with. In this project, I explored functional programming concepts using the Erlang language, which emphasizes immutability, recursion, pattern matching, and message-passing concurrency. The goal of this project was to better understand how functional languages structure programs and manage state differently than traditional imperative languages.

The software I wrote is a small functional programming “playground” built in Erlang. It contains multiple functions that demonstrate core features of the language, including recursion (factorial and Fibonacci), list processing, higher-order functions (map, filter, and foldl), pattern matching with guards, formatted output, and basic concurrency using processes and message passing. The program runs in the terminal and prints the results of several function calls to demonstrate how each concept works in practice.

My purpose for writing this software was to gain hands-on experience with Erlang’s syntax and functional programming style. Instead of following a single tutorial project, I built a collection of small experiments to understand how recursion replaces loops, how immutable data structures are manipulated, and how Erlang handles concurrency using lightweight processes and message passing.

[Software Demo Video](http://youtube.link.goes.here)

# Development Environment

The software was developed using Visual Studio Code as the code editor and the Erlang/OTP runtime installed on Windows. The Erlang shell (erl) was used to compile and run the program from the integrated terminal in VS Code. Git and GitHub were used for version control and publishing the project.

The programming language used in this project is Erlang. The standard Erlang library was used, including functions from the lists module such as map, filter, and foldl. No external third-party libraries were required for this project.

# Useful Websites

{Make a list of websites that you found helpful in this project}
* [Tutorialspoint](https://www.tutorialspoint.com/erlang/index.htm)
* [Erlang](https://www.erlang.org/faq/introduction.html)

# AI Disclousre 

AI Disclosure

I used AI tools (such as ChatGPT) to support my learning process while working on this project. AI was primarily used as a learning assistant to help clarify Erlang syntax, explain how recursion and pattern matching work in practice, and troubleshoot issues related to compiling and running Erlang code in my development environment.

For example, AI helped me understand how to structure an Erlang module, how to define and export functions, and how to correctly run the program from the command line in Windows. AI suggestions influenced parts of the program structure, such as how recursive list functions are written and how output is displayed using Erlang’s standard I/O functions.

However, I reviewed, tested, and modified all code myself to ensure I understood how it worked. The final implementation reflects my own understanding of Erlang concepts, and I can explain each part of the program and why it functions the way it does. AI was used to support learning and problem-solving, not to replace my own work or understanding.

# Future Work

{Make a list of things that you need to fix, improve, and add in the future.}
* Add a simple user input loop to allow users to choose which functions to run.
* Expand the concurrency example to include multiple worker processes and more complex message passing patterns.
* Refactor parts of the code to improve organization as the project grows.