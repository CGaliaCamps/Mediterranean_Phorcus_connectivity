#!/bin/bash

INPATH=/piec2/cgalia/Phorcus/0rawdata/

cd $INPATH

for folder in plate4;

	do
		/home/soft/stacks-2.54/bin/process_radtags \
			-1 ./$folder/*R1_001.fastq.gz -2 ./$folder/*R2_001.fastq.gz \
			-b ./$folder/GBS-ApeKI-1-96_barcodes_$folder\_CG.txt -y fastq -r -c -q \
			-e apeKI -o ./demultiplex
	done



