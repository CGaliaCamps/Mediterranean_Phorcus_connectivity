#!/bin/bash

INPATH=/piec2/cgalia/Phorcus/2genotyping/bcftools

cd $INPATH


########## Get subsets of your data for each species

#/home/soft/vcftools/bin/vcftools --vcf $INPATH/Phorcus_2sp.vcf --keep ./subsets/Phorcus.txt --recode --out $INPATH/Phorcus_2sp_bo
/home/soft/vcftools/bin/vcftools --vcf $INPATH/Phorcus_2sp_bo.recode.vcf --keep ./subsets/Part.txt --recode --out $INPATH/Phorcus_art
/home/soft/vcftools/bin/vcftools --vcf $INPATH/Phorcus_2sp_bo.recode.vcf --keep ./subsets/Ptur.txt --recode --out $INPATH/Phorcus_tur

mv $INPATH/Phorcus_2sp.vcf $INPATH/Phorcus_all.vcf.nouse
#mkdir filtered


########Get your files for alla samples (validate weird samples and if they are hybrids)


for file in Phorcus_2sp*;
	do
		base=${file%%.recode*}

		 /home/soft/vcftools/bin/vcftools --vcf $INPATH/$file \
                --chr OV121081.1 --chr OV121082.1 --chr OV121083.1 --chr OV121084.1 --chr OV121085.1 \
                --chr OV121086.1 --chr OV121087.1 --chr OV121088.1 --chr OV121089.1 --chr OV121090.1 \
                --chr OV121091.1 --chr OV121092.1 --chr OV121093.1 --chr OV121094.1 --chr OV121095.1 \
                --chr OV121096.1 --chr OV121097.1 --chr OV121098.1 \
		--remove-indv Part_IPSHIK_21 --remove-indv Part_LIV_1 \ ##These two samples are corrupted
                --remove-indels --minGQ 98 --minDP 5 --min-alleles 2 --max-alleles 2 --maf 0.05 \
                --recode --out $INPATH/filtered/OnlyChr_biallele_0.05maf_5DP_$base


		/home/soft/vcftools/bin/vcftools --vcf $INPATH/$file \
		--remove-indv Part_IPSHIK_21 --remove-indv Part_LIV_1 --remove-indv Ptur_LAT_20 \
		--remove-indv Pturb_PDS_11 --remove-indv Part_IPSHIK_1 --remove-indv Ptur_CRT_1 \
		--remove-indv Part_CYP_81 --remove-indv Part_FB_1 \
		--chr OV121081.1 --chr OV121082.1 --chr OV121083.1 --chr OV121084.1 --chr OV121085.1 \
                --chr OV121086.1 --chr OV121087.1 --chr OV121088.1 --chr OV121089.1 --chr OV121090.1 \
                --chr OV121091.1 --chr OV121092.1 --chr OV121093.1 --chr OV121094.1 --chr OV121095.1 \
                --chr OV121096.1 --chr OV121097.1 --chr OV121098.1 \
		--remove-indels --minGQ 98 --minDP 5 --min-alleles 2 --max-alleles 2 --maf 0.05 \
		--recode --out $INPATH/filtered/NoRare_OnlyChr_biallele_0.05maf_5DP_$base


		/home/soft/vcftools/bin/vcftools --vcf $INPATH/$file \
                --chr OV121099.1 \
                --remove-indels --minGQ 98 --minDP 5 --min-alleles 2 --max-alleles 2 \
		--remove-indv Part_IPSHIK_21 --remove-indv Part_LIV_1 \ ##These two samples are corrupted
                --recode --out $INPATH/filtered/Mito_biallele_5DP_$base


		/home/soft/vcftools/bin/vcftools --vcf $INPATH/$file \
		--remove-indv Part_IPSHIK_21 --remove-indv Part_LIV_1 --remove-indv Ptur_LAT_20 \
                --remove-indv Pturb_PDS_11 --remove-indv Part_IPSHIK_1 --remove-indv Ptur_CRT_1 \
                --remove-indv Part_CYP_81 --remove-indv Part_FB_1 \
                --chr OV121099.1 \
                --remove-indels --minGQ 98 --minDP 5 --min-alleles 2 --max-alleles 2 \
                --recode --out $INPATH/filtered/NoRare_Mito_biallele_5DP_$base
	done


########Get your files for P. articulatus (no rare nuclear and mito)


for file in Phorcus_art*;
	do
		base=${file%%.recode*}

                /home/soft/vcftools/bin/vcftools --vcf $INPATH/$file \
                --remove-indv Part_IPSHIK_21 --remove-indv Part_LIV_1 --remove-indv Ptur_LAT_20 \
                --remove-indv Pturb_PDS_11 --remove-indv Part_IPSHIK_1 --remove-indv Ptur_CRT_1 \
                --remove-indv Part_CYP_81 --remove-indv Part_FB_1 \
                --chr OV121081.1 --chr OV121082.1 --chr OV121083.1 --chr OV121084.1 --chr OV121085.1 \
                --chr OV121086.1 --chr OV121087.1 --chr OV121088.1 --chr OV121089.1 --chr OV121090.1 \
                --chr OV121091.1 --chr OV121092.1 --chr OV121093.1 --chr OV121094.1 --chr OV121095.1 \
                --chr OV121096.1 --chr OV121097.1 --chr OV121098.1 \
                --remove-indels --minGQ 98 --minDP 5 --min-alleles 2 --max-alleles 2 --maf 0.05 \
                --recode --out $INPATH/filtered/NoRare_OnlyChr_biallele_0.05maf_5DP_$base


                /home/soft/vcftools/bin/vcftools --vcf $INPATH/$file \
                --chr OV121099.1 \
		--remove-indv Part_IPSHIK_21 --remove-indv Part_LIV_1 --remove-indv Ptur_LAT_20 \
                --remove-indv Pturb_PDS_11 --remove-indv Part_IPSHIK_1 --remove-indv Ptur_CRT_1 \
                --remove-indv Part_CYP_81 --remove-indv Part_FB_1 \
                --remove-indels --minGQ 98 --minDP 5 --min-alleles 2 --max-alleles 2 \
                --recode --out $INPATH/filtered/NoRare_Mito_biallele_5DP_$base
	done


########Get your files for P. turbinatus (no rare nuclear and mito)


for file in Phorcus_tur*;
        do
                base=${file%%.recode*}

                /home/soft/vcftools/bin/vcftools --vcf $INPATH/$file \
                --remove-indv Part_IPSHIK_21 --remove-indv Part_LIV_1 --remove-indv Ptur_LAT_20 \
                --remove-indv Pturb_PDS_11 --remove-indv Part_IPSHIK_1 --remove-indv Ptur_CRT_1 \
                --remove-indv Part_CYP_81 --remove-indv Part_FB_1 \
                --chr OV121081.1 --chr OV121082.1 --chr OV121083.1 --chr OV121084.1 --chr OV121085.1 \
                --chr OV121086.1 --chr OV121087.1 --chr OV121088.1 --chr OV121089.1 --chr OV121090.1 \
                --chr OV121091.1 --chr OV121092.1 --chr OV121093.1 --chr OV121094.1 --chr OV121095.1 \
                --chr OV121096.1 --chr OV121097.1 --chr OV121098.1 \
                --remove-indels --minGQ 98 --minDP 5 --min-alleles 2 --max-alleles 2 --maf 0.05 \
                --recode --out $INPATH/filtered/NoRare_OnlyChr_biallele_0.05maf_5DP_$base


                /home/soft/vcftools/bin/vcftools --vcf $INPATH/$file \
                --chr OV121099.1 \
                --remove-indv Part_IPSHIK_21 --remove-indv Part_LIV_1 --remove-indv Ptur_LAT_20 \
                --remove-indv Pturb_PDS_11 --remove-indv Part_IPSHIK_1 --remove-indv Ptur_CRT_1 \
                --remove-indv Part_CYP_81 --remove-indv Part_FB_1 \
                --remove-indels --minGQ 98 --minDP 5 --min-alleles 2 --max-alleles 2 \
                --recode --out $INPATH/filtered/NoRare_Mito_biallele_5DP_$base
        done


######### Filter by missingness


cd $INPATH/filtered

for file in *.vcf;
        do
                base=${file%%.recode*}

	        #filter 70% missingness
                /home/soft/vcftools/bin/vcftools --vcf $file --max-missing 0.7 --recode --out 70_$base
	done

######### Get coverage stats

for file in *.vcf;
	do
		base=${file%%.recode*}

		#get the mean depth statistics
		/home/soft/vcftools/bin/vcftools --vcf $file  --site-mean-depth --out $base

		#get mean depth per sample
                /home/soft/vcftools/bin/vcftools --vcf $file --depth --out $base
	done

