#!/bin/bash

PATH=/piec2/cgalia/Phorcus/2genotyping/bcftools/filtered/plink

cd $PATH

                for file in *.map;
                        do
                                file2=${file%%.map}
                                base=${file2%%.plink}

                                /piec1/software/plink-1.9/plink --noweb --file $file2  --make-bed --out preMDS_$base
                                /piec1/software/plink-1.9/plink --noweb --bfile preMDS_$base --cluster --mds-plot 20 --out ./MDS/MDS_$base
                        done




