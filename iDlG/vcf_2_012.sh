#!/bin/bash

PATH=/piec2/cgalia/Phorcus/2genotyping/bcftools/filtered

		/home/soft/vcftools/bin/vcftools --vcf $PATH/70_NoRare_OnlyChr_biallele_0.05maf_5DP_Phorcus_art.recode.vcf \
		--012  --out $PATH/format_012/70_NoRare_OnlyChr_biallele_0.05maf_5DP_Phorcus_art


                /home/soft/vcftools/bin/vcftools --vcf $PATH/70_NoRare_OnlyChr_biallele_0.05maf_5DP_Phorcus_tur.recode.vcf \
                --012  --out $PATH/format_012/70_NoRare_OnlyChr_biallele_0.05maf_5DP_Phorcus_tur

