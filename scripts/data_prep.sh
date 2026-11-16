#!/bin/bash

# Create working directory inside data
mkdir -p data/working_directory

# Loop through each outlet folder
for outlet_dir in data/sequences_by_outlet/outlet_*/; do
    outlet_name=$(basename "$outlet_dir")
    
    # Loop through each FASTA file
    for fasta_file in "${outlet_dir}"*.fasta; do
        filename=$(basename "$fasta_file")
        
        # Prepend outlet name to header and save to working directory
        awk -v outlet="$outlet_name" '/^>/ {sub(/^>/, ">" outlet "_"); print; next} {print}' \
            "$fasta_file" > "data/working_directory/${outlet}_${filename}"
    done
done

echo "Task 1 complete!"
