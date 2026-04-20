#!/bin/bash
set -e

# Change to the root directory of the project
cd "$(dirname "$0")/.."

echo "Rendering .scad files using local OpenSCAD..."

# Find all scad files and render them
find . -name "*.scad" | while read file; do
    echo "Rendering $file..."
    openscad -o "${file%.scad}.png" "$file" --colorscheme=Tomorrow
done

echo "Done!"
