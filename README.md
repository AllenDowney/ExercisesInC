# Exercises in C

[![tests](https://github.com/AllenDowney/ExercisesInC/actions/workflows/tests.yml/badge.svg)](https://github.com/AllenDowney/ExercisesInC/actions/workflows/tests.yml)

[Allen Downey](https://allendowney.com)

These exercises are for people learning C and the basics of operating systems. They start with compiling a program and work up to memory management, processes, sockets, and threads. I wrote them for a class at Olin College, but you can work through them on your own.

They go with two books:

* [*Think OS: A Brief Introduction to Operating Systems*](https://greenteapress.com/wp/think-os/), by Allen Downey, which is free online.

* [*Head First C*](http://amzn.to/2hsIXmO), by David Griffiths and Dawn Griffiths, O'Reilly Media, 2012. Several exercises refer to its chapters and page numbers. The code from the book is [on GitHub](https://github.com/dogriffiths/HeadFirstC).

**Prerequisites:** You should know how to program in at least one language and be able to use a command line. You don't need to know C.

## Exercises

| Exercise | Topics |
|---|---|
| [1](exercises/ex01/ex01.md) | Compiling, error messages, optimization |
| [2](exercises/ex02/ex02.md) | The address space, stack-allocated data |
| [2.5](exercises/ex02.5/ex02.5.md) | Strings, regular expressions, big integers |
| [3](exercises/ex03/ex03.md) | Writing a small tool, `tee` |
| [4](exercises/ex04/ex04.md) | Separate compilation, Makefiles, unit testing |
| [5](exercises/ex05/ex05.md) | Structs, unions, bitfields, object-oriented C |
| [6](exercises/ex06/ex06.md) | Linked lists, Valgrind |
| [7](exercises/ex07/ex07.md) | Building a hash table |
| [8](exercises/ex08/ex08.md) | Using a library, GLib |
| [9](exercises/ex09/ex09.md) | Processes, `fork` and `exec` |
| [10](exercises/ex10/ex10.md) | Pipes, signal handlers |
| [11](exercises/ex11/ex11.md) | Sockets, clients and servers |
| [12](exercises/ex12/ex12.md) | Threads, synchronization errors, mutexes |
| [13](exercises/ex13/ex13.md) | Finding memory leaks with Valgrind |
| [Web server](exercises/web_server/web_server.md) | Writing a minimal web server |

There are also [reading questions for *Think OS*](reading_questions/thinkos.md), and [example programs](examples), including implementations of locks and a thread-safe queue.

## Getting started

To get the files, [download this zip file](https://github.com/AllenDowney/ExercisesInC/archive/refs/heads/master.zip) or clone the repository:

```
git clone https://github.com/AllenDowney/ExercisesInC
```

If you want to keep your solutions on GitHub, fork the repository first and clone your fork.

The exercises were developed on Linux. On Ubuntu or Debian, this command installs a compiler, `make`, and the tools you need for later exercises:

```
sudo apt-get install build-essential pkg-config libglib2.0-dev valgrind
```

On Windows, you can use the same command in [Windows Subsystem for Linux](https://learn.microsoft.com/en-us/windows/wsl/install). On a Mac, most of the exercises work with the compiler that comes with Xcode, but Valgrind might not be available.

To compile and run a program, change to its directory and run `gcc`:

```
cd ExercisesInC/exercises/ex01
gcc -Wall hello.c -o hello
./hello
```

Some of the programs are incomplete or contain errors, because completing or fixing them is the exercise.

## License

The code is available under the [MIT License](LICENSE), except for files with a different license at the top.
