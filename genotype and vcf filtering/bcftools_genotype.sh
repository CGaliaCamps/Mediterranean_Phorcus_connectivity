#!/bin/bash


INPATH="/piec2/cgalia/Phorcus/2genotyping"
OUTPATH="/piec2/cgalia/Phorcus/2genotyping/bcftools"
REF="/piec2/cgalia/Phorcus/Phorcus_Genome/GCA_921293015.1_xgPhoLine1.1_genomic.fna"
CORES=20

mkdir $OUTPATH

realpath $INPATH/*.bam  > $OUTPATH/pathlist.txt

/home/soft/samtools-20211022/bcftools/bcftools mpileup --threads $CORES -Ov --annotate FORMAT/AD,FORMAT/DP,INFO/AD --fasta-ref $REF -b $OUTPATH/pathlist.txt | /home/soft/samtools-20211022/bcftools/bcftools call --threads $CORES -mv | /home/soft/samtools-20211022/bcftools/bcftools annotate --set-id +'%CHROM\_%POS' > ${OUTPATH}/Phorcus_2sp.vcf
