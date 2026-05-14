# Performance Comparison of Programming Language

![results](./results.png)
Chart generated from [results.csv](./results.csv)

This is a very simple and naive test for comparing some languages that I'm interested in.
The test is a loop counting from 100M to 0, repetaed 20 times using perf tool (`perf stat -r 20 -d <cmd>`).

It is a CPU-bound task that does not take into account any high-level language features.
For instance, if you do not use local vars in some languages (by removing functions) or if you substitute `>` with `pos?` in the LISP ones performances will degrade very quickly.

The C and Rust versions are twofold, as both standard compilation and compilation with optimizations enabled were tested.

## Run Tests

```sh
sh build.sh
sh run.sh
sh clean.sh
```

## Configuration

### Language Versions
Lua 5.5.0
Janet 1.41.2-ee04bdc
Clojure 1.12.3.1577
babashka v1.12.218
Elixir 1.19.5 (erts-16.3.1)
ruby 3.4.8
Python 3.14.4
openjdk 26.0.1
OCaml 5.4.1
go 1.25.3
rustc 1.95.0

### Hardware
PC: 83HX (IdeaPad Slim 5AMD Ryzen AI 7 350 (8+6+2) @ 5.09 GHz / AMD Radeon 860M Graphics (Integrated)
OS: Omarchy 3.7.1 / Linux 7.0.3-arch1-2 / Hyprland 0.54.3 (Wayland) / kitty 0.46.2
CC: gcc version 16.1.1 20260430 / ldd (GNU libc) 2.43

## References

This originate from a simple interest in replicating something I read in an
[old thread](https://github.com/janet-lang/janet/discussions/554) in the Janet project discussions.
