#!/bin/bash


#########################     FOR READS PROPERLY TRIMMED    ######################

GENOME="/piec2/cgalia/Phorcus/Phorcus_Genome/GCA_921293015.1_xgPhoLine1.1_genomic.fna"
READS="/piec2/cgalia/Phorcus/1filtdata"
OUTPUT="/piec2/cgalia/Phorcus/2genotyping"


###index your genome###
bwa index ${GENOME}

cd $READS

for file in *reverse_paired.fq;

	do
		name=${file%_reverse*}

		###map, sort and save as bam your alignment###

		bwa mem ${GENOME} ${READS}/$name\_forward_paired.fq $READS/$name\_reverse_paired.fq -t 16 -M  > ${OUTPUT}/$name\_map.sam
		/home/soft/samtools-1.3.1/samtools addreplacerg ${OUTPUT}/$name\_map.sam -r ID:$name -r SM:$name > ${OUTPUT}/$name\_rg.sam
		rm ${OUTPUT}/$name\_map.sam
		/home/soft/samtools-1.3.1/samtools view -S -b ${OUTPUT}/$name\_rg.sam > ${OUTPUT}/$name\.bam
		rm ${OUTPUT}/$name\_rg.sam
		/home/soft/samtools-1.3.1/samtools sort ${OUTPUT}/$name\.bam > ${OUTPUT}/$name\_sorted.bam
		/home/soft/samtools-1.3.1/samtools index ${OUTPUT}/$name\_sorted.bam

		gzip $READS/$name\_forward_paired.fq
		gzip $READS/$name\_reverse_paired.fq

	done
