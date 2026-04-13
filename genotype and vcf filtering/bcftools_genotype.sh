#!/bin/bash


INPATH="/MY/PATH/Phorcus/2genotyping"
OUTPATH="/MY/PATH/Phorcus/2genotyping/bcftools"
REF="/MY/PATH/Phorcus/Phorcus_Genome/GCA_921293015.1_xgPhoLine1.1_genomic.fna"
CORES=20

mkdir $OUTPATH

realpath $INPATH/*.bam  > $OUTPATH/pathlist.txt

/home/soft/samtools-20211022/bcftools/bcftools mpileup --threads $CORES -Ov --annotate FORMAT/AD,FORMAT/DP,INFO/AD --fasta-ref $REF -b $OUTPATH/pathlist.txt | /home/soft/samtools-20211022/bcftools/bcftools call --threads $CORES -mv | /home/soft/samtools-20211022/bcftools/bcftools annotate --set-id +'%CHROM\_%POS' > ${OUTPATH}/Phorcus_2sp.vcf
