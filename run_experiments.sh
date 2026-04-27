#!/bin/bash

OPS=10000
THREADS=(1 2 4 8)
BINARIES=("list_global" "list_rw" "list_node")

echo "Scenario,Implementation,Threads,Time(s)" > results.csv

echo "Running experiments..."

# Table 4.3: High Read (99.9% Search, 0.05% Insert, 0.05% Delete)
for bin in "${BINARIES[@]}"; do
    for t in "${THREADS[@]}"; do
        RESULT=$(./$bin $t $OPS 0.999 0.0005 0.0005)
        echo "High_Read,$bin,$RESULT" >> results.csv
    done
done

# Table 4.4: High Update (80% Search, 10% Insert, 10% Delete)
for bin in "${BINARIES[@]}"; do
    for t in "${THREADS[@]}"; do
        RESULT=$(./$bin $t $OPS 0.80 0.10 0.10)
        echo "High_Update,$bin,$RESULT" >> results.csv
    done
done

echo "Done! Results exported to results.csv"