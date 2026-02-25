
library(tidyverse)

setwd("F:/Phorcus/Enviroadapt")


Ptur <- read.table(file="Phorcus_tur_Candidate_4eixos.txt")
Ptur <- as.data.frame(Ptur$snp)


Part <- read.table(file="Phorcus_art_Candidate_2eixos.txt")
Part <- as.data.frame(Part$snp)

Ptur <- Ptur %>% separate(`Ptur$snp`, into = c("chrom", "Position", "nucleotide"),  sep = '_')
Part <- Part %>% separate(`Part$snp`, into = c("chrom", "Position", "nucleotide"),  sep = '_')

Ptur$Position <- as.numeric(Ptur$Position)
Part$Position <- as.numeric(Part$Position)


Ptur_chr1 <- Ptur[Ptur$chrom == "OV121081.1",]
Part_chr1 <- Part[Part$chrom == "OV121081.1",]

Ptur_chr2 <- Ptur[Ptur$chrom == "OV121082.1",]
Part_chr2 <- Part[Part$chrom == "OV121082.1",]

Ptur_chr3 <- Ptur[Ptur$chrom == "OV121083.1",]
Part_chr3 <- Part[Part$chrom == "OV121083.1",]

Ptur_chr4 <- Ptur[Ptur$chrom == "OV121084.1",]
Part_chr4 <- Part[Part$chrom == "OV121084.1",]

Ptur_chr5 <- Ptur[Ptur$chrom == "OV121085.1",]
Part_chr5 <- Part[Part$chrom == "OV121085.1",]

Ptur_chr6 <- Ptur[Ptur$chrom == "OV121086.1",]
Part_chr6 <- Part[Part$chrom == "OV121086.1",]

Ptur_chr7 <- Ptur[Ptur$chrom == "OV121087.1",]
Part_chr7 <- Part[Part$chrom == "OV121087.1",]

Ptur_chr8 <- Ptur[Ptur$chrom == "OV121088.1",]
Part_chr8 <- Part[Part$chrom == "OV121088.1",]

Ptur_chr9 <- Ptur[Ptur$chrom == "OV121089.1",]
Part_chr9 <- Part[Part$chrom == "OV121089.1",]

Ptur_chr10 <- Ptur[Ptur$chrom == "OV121090.1",]
Part_chr10 <- Part[Part$chrom == "OV121090.1",]

Ptur_chr11 <- Ptur[Ptur$chrom == "OV121091.1",]
Part_chr11 <- Part[Part$chrom == "OV121091.1",]

Ptur_chr12 <- Ptur[Ptur$chrom == "OV121092.1",]
Part_chr12 <- Part[Part$chrom == "OV121092.1",]

Ptur_chr13 <- Ptur[Ptur$chrom == "OV121093.1",]
Part_chr13 <- Part[Part$chrom == "OV121093.1",]

Ptur_chr14 <- Ptur[Ptur$chrom == "OV121094.1",]
Part_chr14 <- Part[Part$chrom == "OV121094.1",]

Ptur_chr15 <- Ptur[Ptur$chrom == "OV121095.1",]
Part_chr15 <- Part[Part$chrom == "OV121095.1",]

Ptur_chr16 <- Ptur[Ptur$chrom == "OV121096.1",]
Part_chr16 <- Part[Part$chrom == "OV121096.1",]

Ptur_chr17 <- Ptur[Ptur$chrom == "OV121097.1",]
Part_chr17 <- Part[Part$chrom == "OV121097.1",]

Ptur_chr18 <- Ptur[Ptur$chrom == "OV121098.1",]
Part_chr18 <- Part[Part$chrom == "OV121098.1",]




# Calcular las diferencias absolutas entre los valores de tabla1 y tabla2
diferencias_chr1 <- abs(outer(Ptur_chr1$Position, Part_chr1$Position, "-"))
diferencias_chr2 <- abs(outer(Ptur_chr2$Position, Part_chr2$Position, "-"))
diferencias_chr3 <- abs(outer(Ptur_chr3$Position, Part_chr3$Position, "-"))
diferencias_chr4 <- abs(outer(Ptur_chr4$Position, Part_chr4$Position, "-"))
diferencias_chr5 <- abs(outer(Ptur_chr5$Position, Part_chr5$Position, "-"))
diferencias_chr6 <- abs(outer(Ptur_chr6$Position, Part_chr6$Position, "-"))
diferencias_chr7 <- abs(outer(Ptur_chr7$Position, Part_chr7$Position, "-"))
diferencias_chr8 <- abs(outer(Ptur_chr8$Position, Part_chr8$Position, "-"))
diferencias_chr9 <- abs(outer(Ptur_chr9$Position, Part_chr9$Position, "-"))
diferencias_chr10 <- abs(outer(Ptur_chr10$Position, Part_chr10$Position, "-"))
diferencias_chr11 <- abs(outer(Ptur_chr11$Position, Part_chr11$Position, "-"))
diferencias_chr12 <- abs(outer(Ptur_chr12$Position, Part_chr12$Position, "-"))
diferencias_chr13 <- abs(outer(Ptur_chr13$Position, Part_chr13$Position, "-"))
diferencias_chr14 <- abs(outer(Ptur_chr14$Position, Part_chr14$Position, "-"))
diferencias_chr15 <- abs(outer(Ptur_chr15$Position, Part_chr15$Position, "-"))
diferencias_chr16 <- abs(outer(Ptur_chr16$Position, Part_chr16$Position, "-"))
diferencias_chr17 <- abs(outer(Ptur_chr17$Position, Part_chr17$Position, "-"))
diferencias_chr18 <- abs(outer(Ptur_chr18$Position, Part_chr18$Position, "-"))



diferencias <- c(diferencias_chr1, diferencias_chr2, diferencias_chr3, diferencias_chr4, diferencias_chr5, diferencias_chr6,
                 diferencias_chr7, diferencias_chr8, diferencias_chr9, diferencias_chr10, diferencias_chr11, diferencias_chr12,
                 diferencias_chr13, diferencias_chr14, diferencias_chr15, diferencias_chr16, diferencias_chr17,diferencias_chr18)


# Contar cuántas diferencias están en cada rango
rango_1_30 <- sum(diferencias >= 0 & diferencias <= 30)
rango_31_100 <- sum(diferencias > 31 & diferencias <= 300)
rango_100_inf <- sum(diferencias > 301 & diferencias <= 3000)
rango_max <- sum(diferencias > 3001)


counts <- c(rango_1_30, rango_31_100, rango_100_inf, rango_max)
distance <- c("aa_1-10", "aa_10-100", "aa_100-1000", "aa_1000")

to_plot <- data.frame(counts=counts, distance=distance)

library(ggplot2)

pdf("distance_aa_1st axis.pdf", width=5, height=3)
ggplot(to_plot, aes(x=distance, y=counts))+
  geom_bar(stat="identity")+
  scale_y_log10()+
  theme_classic()
dev.off()


boxplot <- as.data.frame(diferencias)
boxplot$cosa <- "cosa" 


svg("distance_aa_1st axis.svg", width=5, height=2)
ggplot(boxplot, aes(x=diferencias, y=cosa))+
  
 # scale_colour_manual(values="purple")+
  geom_jitter(alpha=0.1)+
  geom_violin()+
  #scale_x_log10(limits=c(0,3000000000))+
    theme_classic()
dev.off()



