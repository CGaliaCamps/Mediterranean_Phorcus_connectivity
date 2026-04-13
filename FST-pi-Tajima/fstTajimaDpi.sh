#!/bin/bash

inpath=/piec2/cgalia/Phorcus/2genotyping/bcftools/filtered/


#Let's strt with Phorcus turbinatus
outpath=/piec2/cgalia/Phorcus/3adaptation_FST/Pturbinatus/

#Calculate pi, tajima'sD and global FST
vcftools --vcf $inpath/70_NoRare_OnlyChr_biallele_0.05maf_5DP_Phorcus_tur.recode.vcf --window-pi 10000 --out $outpath/pi_10000
vcftools --vcf $inpath/70_NoRare_OnlyChr_biallele_0.05maf_5DP_Phorcus_tur.recode.vcf --TajimaD 10000 --out $outpath/TajimaD_10000

cd $outpath

vcftools --vcf $inpath/70_NoRare_OnlyChr_biallele_0.05maf_5DP_Phorcus_tur.recode.vcf \
	 --weir-fst-pop AT.txt --weir-fst-pop BLA.txt --weir-fst-pop CRT.txt \
	 --weir-fst-pop IPACH.txt --weir-fst-pop IPSHIK.txt --weir-fst-pop LAT.txt \
         --weir-fst-pop LDM.txt --weir-fst-pop LIV.txt --weir-fst-pop PDS.txt --weir-fst-pop SA.txt \
         --fst-window-size 10000 --out $outpath/global_fst_10000

#calculate pairwise FST for population
for pop1 in *.txt;

	do

	for pop2 in *.txt;

		do

		vcftools --vcf $inpath/70_NoRare_OnlyChr_biallele_0.05maf_5DP_Phorcus_tur.recode.vcf\
			 --weir-fst-pop $pop1 --weir-fst-pop $pop2 --fst-window-size 10000 \
			 --out $outpath/$pop1\_vs_$pop2\_fst_10000

		done

	done

#calculate pairwise FST for genetic cluster
for pop1 in *.txt_group;

        do

        for pop2 in *.txt_group;

                do

                vcftools --vcf $inpath/70_NoRare_OnlyChr_biallele_0.05maf_5DP_Phorcus_tur.recode.vcf\
                         --weir-fst-pop $pop1 --weir-fst-pop $pop2 --fst-window-size 10000 \
                         --out $outpath/$pop1\_vs_$pop2\_fst_10000

                done

        done




#Now, with Phorcus articulatus

outpath=/piec2/cgalia/Phorcus/3adaptation_FST/Particulatus/

#Calculate pi, tajima'sD and global FST
vcftools --vcf $inpath/70_NoRare_OnlyChr_biallele_0.05maf_5DP_Phorcus_art.recode.vcf --window-pi 10000 --out $outpath/pi_10000
vcftools --vcf $inpath/70_NoRare_OnlyChr_biallele_0.05maf_5DP_Phorcus_art.recode.vcf --TajimaD 10000 --out $outpath/TajimaD_10000

cd $outpath

vcftools --vcf $inpath/70_NoRare_OnlyChr_biallele_0.05maf_5DP_Phorcus_art.recode.vcf \
	 --weir-fst-pop CRT.txt --weir-fst-pop CYP.txt --weir-fst-pop IPACH.txt \
         --weir-fst-pop FB.txt --weir-fst-pop LIV.txt --weir-fst-pop IPSHIK.txt \
         --fst-window-size 10000 --out $outpath/global_fst_10000

#calculate pairwise FST

for pop1 in *.txt;

        do

        for pop2 in *.txt;

                do

                vcftools --vcf $inpath/70_NoRare_OnlyChr_biallele_0.05maf_5DP_Phorcus_art.recode.vcf \
			 --weir-fst-pop $pop1 --weir-fst-pop $pop2 --fst-window-size 10000 \
                         --out $outpath/$pop1\_vs_$pop2\_fst_10000

                done

        done


#calculate pairwise FST for genetic cluster
for pop1 in *.txt_group;

        do

        for pop2 in *.txt_group;

                do

                vcftools --vcf $inpath/70_NoRare_OnlyChr_biallele_0.05maf_5DP_Phorcus_art.recode.vcf\
                         --weir-fst-pop $pop1 --weir-fst-pop $pop2 --fst-window-size 10000 \
                         --out $outpath/$pop1\_vs_$pop2\_fst_10000

                done

        done


