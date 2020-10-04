#!/bin/bash
IP=192.0.2.28
IP=192.0.2.11

for file in roomLayout.svg scan-3D.scad distanceGraph.svg scan.csv; do
    echo "=======> $file"
    curl "http://$IP/$file" >img/$file
done

