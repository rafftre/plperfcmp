#!/bin/bash

rm -rf .zig-cache
rm -rf zig-out
rm test-c*
rm test-rs*
rm *.class
rm *.cm*
rm counter/counter

echo "All built files have been removed"
