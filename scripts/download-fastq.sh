#!/bin/bash

# Set error handling
set -euo pipefail

# Change to the directory where this script is saved. This changes directory to scripts (where we started)
cd "$(dirname "${BASH_SOURCE[0]}")"

#Define variables
study_id="SRP255885"
fastq_r1="subset-SRR11518889_1.fastq.gz"
fastq_r2="subset-SRR11518889_2.fastq.gz"
fastq_url="https://raw.githubusercontent.com/AlexsLemonade/reproducible-research/main/instructor_notes/fastq_subset/"
data_dir="../data/raw/fastq/$study_id"

# Make a directory to hold FASTQ files from this directory. We want to go to data/raw to save the fastq. -p if the final folder does not exist, it will make the directory
mkdir -p ../data/raw/fastq/SRP255885

# Print an indicator
echo "Obtainig R1 file"

# Download the R1 file. -0 is an option from curl
curl -O https://raw.githubusercontent.com/AlexsLemonade/reproducible-research/main/instructor_notes/fastq_subset/subset-SRR11518889_1.fastq.gz

# Count how many lines are in the file. gunzip with -c do it does not uncompressed, just counts in the uncompressed
echo "The number of lines in subset-SRR11518889_1.fastq.gz is:"
gunzip -c subset-SRR11518889_1.fastq.gz | wc -l

# Move to where we keep the FASTQ files
mv subset-SRR11518889_1.fastq.gz ../data/raw/fastq/SRP255885


# Print an indicator
echo "Obtainig R2 file"

# Download the R2 file. -0 is an option from curl
curl -O https://raw.githubusercontent.com/AlexsLemonade/reproducible-research/main/instructor_notes/fastq_subset/subset-SRR11518889_2.fastq.gz

# Count how many lines are in the file. gunzip with -c do it does not uncompressed, just counts in the uncompressed
echo "The number of lines in subset-SRR11518889_2.fastq.gz is:"
gunzip -c subset-SRR11518889_2.fastq.gz | wc -l

# Move to where we keep the FASTQ files
mv subset-SRR11518889_2.fastq.gz ../data/raw/fastq/SRP255885
