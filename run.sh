#!/bin/bash

set -euo pipefail

OUTPUT_CSV="results.csv"
PLOT_PNG="results.png"

run_perf() {
    local lang="$1"
    shift

    local elapsed

    elapsed=$(
        perf stat -r 2 -d "$@" 2>&1 \
            | awk '/seconds time elapsed/ {val = $1 * 1000} END {print val}'
    )

    echo "$lang,$elapsed" >> "$OUTPUT_CSV"

    printf "%-10s %sms\n" "$lang" "$elapsed"
}

# collect results into csv

echo "lang,ms" > "$OUTPUT_CSV"
run_perf "C"          ./test-c
run_perf "C (opt)"    ./test-co3
run_perf "Zig"        ./zig-out/bin/test-zig
run_perf "Rust"       ./test-rs
run_perf "Rust (opt)" ./test-rso3
run_perf "Java"       java Test
run_perf "OCaml"      ./test-ml
run_perf "Go"         ./counter/counter
run_perf "Lua"        lua test.lua
run_perf "Janet"      janet test.janet
run_perf "Clojure"    clojure -M test.clj
#run_perf "Babashka"   bb test.clj
run_perf "Elixir"     elixir test.exs
run_perf "Ruby"       ruby test.rb
run_perf "Python"     python test.py

# sort csv by increasing elapsed time

tmp=$(mktemp)

{
    head -n1 "$OUTPUT_CSV"
    tail -n +2 "$OUTPUT_CSV" | sort -t, -k2 -n
} > "$tmp"

mv "$tmp" "$OUTPUT_CSV"

echo "Results saved to $OUTPUT_CSV"

# create a chart for the results

gnuplot <<EOF
set datafile separator ","

set terminal pngcairo size 1000,600
set output "$PLOT_PNG"

set title "Counter Loop (20x100M Iterations)"
set xlabel "Language"
set ylabel "Time (ms)"

set style data histograms
set style fill solid
set boxwidth 0.8

set grid ytics
set xtics rotate by -45

unset key

plot "$OUTPUT_CSV" using 2:xtic(1)
EOF

echo "Chart saved to $PLOT_PNG"
