#!/bin/bash

PATH=/piec2/cgalia/Phorcus/2genotyping/bcftools/filtered

cd $PATH

mkdir plink

for file in *vcf;

 	do
                base=${file%%.recode*}
                /home/soft/vcftools/bin/vcftools --vcf $file --plink --out $PATH/$folder/plink/$base.plink
        done

cd plink

for file in *.ped;

        do
                base=${file%.ped}
                nom=${file%.plink}

                /piec1/software/plink-1.9/plink --noweb --file $base --recodeA --out $PATH/$folder/plink/$nom
        done

cd ../


