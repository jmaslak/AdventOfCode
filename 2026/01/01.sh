#!/bin/bash
set -e

echo -n "Part 1: "
sort -n input | uniq -c | sort -n | tail -3 | awk '{print $2}' | sed | ( tr '\n' '*' ; echo 1) | bc

echo -n "Part 2: "
sort -n input | uniq -c | sort -n | head -3 | awk '{print $2}' | sed | ( tr '\n' '*' ; echo 1) | bc

