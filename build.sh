#!/bin/bash

echo "Building C"
gcc -std=c11 -Wall test.c -o test-c

echo "Building C (opt)"
gcc -std=c11 -Wall -O3 test.c -o test-co3

echo "Building Zig"
zig build --release=fast

echo "Building Rust"
rustc -o test-rs test.rs

echo "Building Rust (opt)"
rustc -C opt-level=3 -o test-rso3 test.rs

echo "Building Java"
javac Test.java

echo "Building OCaml"
ocamlc -o test-ml test.ml

echo "Building Go"
cd counter
go build
cd ..
