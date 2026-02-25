install.packages("CMplot")
library("CMplot")
source("https://raw.githubusercontent.com/YinLiLin/CMplot/master/R/CMplot.r")
library("dplyr")
library("scales")


setwd("E:/Phorcus/FST_pi_TajimaD/Particulatus")
options(scipen=999)

####Pi####
df1 <- read.table(file="pi_10000.windowed.pi", 
                 sep = "\t", header=TRUE)

#### converteix cada dataset a un fitxer independent ####
df1bo <- df1[,c(1,2,5)]
df1bo <- cbind(df1bo, "SNP"= 1:nrow(df1bo)) 
head(df1bo)
df1bo$CHROM<-gsub("chrPGA_chromosome_","",as.character(df1bo$CHROM))
head(df1bo)
df1bo <- df1bo %>% select(SNP, everything())
head(df1bo)
df1bo$SNP <- as.character(df1bo$SNP)
colnames(df1bo) <- c("SNP", "chr", "position", "Pi")
head(df1bo)

#### plot ####
CMplot(df1bo, plot.type="m", type="p",r=0.5, band=1, outward=T, col=c("grey30","grey60"), 
       #threshold=list(c(0.73)), 
       ylim=list(c(0,0.004)), 
       signal.line = NULL,  cir.band = 0.1, LOG10=F, chr.border=FALSE, 
       # highlight=SNPs, highlight.col="darkred", highlight.cex = 0.35,
       #threshold.col=c("#d35400"), signal.col=c("#d35400"), 
       #chr.labels=paste("Chr",c(1:16),sep=""), 
       signal.cex=c(0.35), 
       ylab=c("global pi"), 
       #chr.den.col=c("lightblue","lightblue", "#1f618d", "black"), 
       cex=c(0.25), 
       file="pdf", height=3, width=10)





####TajimaD####
df1 <- read.table(file="TajimaD_10000.Tajima.D", 
                  sep = "\t", header=TRUE)

#### converteix cada dataset a un fitxer independent ####
df1bo <- df1[,c(1,2,4)]
df1bo <- cbind(df1bo, "SNP"= 1:nrow(df1bo)) 
head(df1bo)
df1bo$CHROM<-gsub("chrPGA_chromosome_","",as.character(df1bo$CHROM))
head(df1bo)
df1bo <- df1bo %>% select(SNP, everything())
head(df1bo)
df1bo$SNP <- as.character(df1bo$SNP)
colnames(df1bo) <- c("SNP", "chr", "position", "TajimaD")
head(df1bo)

#### plot ####
CMplot(df1bo, plot.type="m", type="p",r=0.5, band=1, outward=T, col=c("grey30","grey60"), 
       #threshold=list(c(0.73)), 
       #ylim=list(c(0,0.004)), 
       signal.line = NULL,  cir.band = 0.1, LOG10=F, chr.border=FALSE, 
       # highlight=SNPs, highlight.col="darkred", highlight.cex = 0.35,
       #threshold.col=c("#d35400"), signal.col=c("#d35400"), 
       #chr.labels=paste("Chr",c(1:16),sep=""), 
       signal.cex=c(0.35), 
       ylab=c("TajimaD"), 
       #chr.den.col=c("lightblue","lightblue", "#1f618d", "black"), 
       cex=c(0.25), 
       file="pdf", height=3, width=10)






#### global FST ####
#### llegir dades ####

df1 <- read.table(file="global_fst_10000.windowed.weir.fst", 
                  sep = "\t", header=TRUE)

#### converteix cada dataset a un fitxer independent ####
df1bo <- df1[,c(1,2,5)]
df1bo <- cbind(df1bo, "SNP"= 1:nrow(df1bo)) 
df1bo$CHROM<-gsub("chrPGA_chromosome_","",as.character(df1bo$CHROM))
df1bo <- df1bo %>% select(SNP, everything())
df1bo$SNP <- as.character(df1bo$SNP)
colnames(df1bo) <- c("SNP", "chr", "position", "global FST")
head(df1bo)


# #### defineix primer les regions dels cromosomes####
# SNPchr11 <- df1bo[df1bo$chr==11 & df1bo$position > 4000000 & df1bo$position < 9500000 & df1bo$NC_vs_others > -1, 1]
# SNPchr4 <- df1bo[df1bo$chr==4 & df1bo$position > 4250000 & df1bo$position < 19000000 & df1bo$NC_vs_others > -1, 1]
# SNPchr2 <- df1bo[df1bo$chr==2 & df1bo$position > 2000000 & df1bo$position < 18000000 & df1bo$NC_vs_others > -1, 1]
# SNPchr16 <- df1bo[df1bo$chr==16 & df1bo$position > 5000000 & df1bo$position < 20000000 & df1bo$NC_vs_others > -1, 1]
# 
# SNPs <- c(SNPchr11, SNPchr4, SNPchr2, SNPchr16)

#### plot ####
CMplot(df1bo, plot.type="m", type="p",r=0.5, band=1, outward=T, col=c("grey30","grey60"), 
       #threshold=list(c(0.73)), 
       ylim=list(c(-0.1,1)), 
       signal.line = NULL,  cir.band = 0.1, LOG10=F, chr.border=FALSE, 
       # highlight=SNPs, highlight.col="darkred", highlight.cex = 0.35,
       #threshold.col=c("#d35400"), signal.col=c("#d35400"), 
       #chr.labels=paste("Chr",c(1:16),sep=""), 
       signal.cex=c(0.35), 
       ylab=c("globalFST"), 
       #chr.den.col=c("lightblue","lightblue", "#1f618d", "black"), 
       cex=c(0.25), 
       file="pdf", height=3, width=10)
    









#### Pairwise ####

df2 <- read.table(file="FB.txt_group_vs_LIV_IPSHIK.txt_group_fst_10000.windowed.weir.fst", ###Substitue names each time
                  sep = "\t", header=TRUE)



#### converteix cada dataset a un fitxer independent ####
df2bo <- df2[,c(1,2,5)]
df2bo <- cbind(df2bo, "SNP"= 1:nrow(df2bo)) 
df2bo$CHROM<-gsub("chrPGA_chromosome_","",as.character(df2bo$CHROM))
df2bo <- df2bo %>% select(SNP, everything())
df2bo$SNP <- as.character(df2bo$SNP)
colnames(df2bo) <- c("SNP", "chr", "position", "FB vs. LIV_IPSHIK FST")
head(df2bo)


#### plot ####
CMplot(df2bo, plot.type="m", type="p",r=0.5, band=1, outward=T, col=c("grey30","grey60"), 
       #threshold=list(c(0.73)), 
       ylim=list(c(-0.1,1)), 
       signal.line = NULL,  cir.band = 0.1, LOG10=F, chr.border=FALSE, 
       # highlight=SNPs, highlight.col="darkred", highlight.cex = 0.35,
       #threshold.col=c("#d35400"), signal.col=c("#d35400"), 
       #chr.labels=paste("Chr",c(1:16),sep=""), 
       signal.cex=c(0.35), 
       ylab=c("FB vs. LIV_IPSHIK FST"), 
       #chr.den.col=c("lightblue","lightblue", "#1f618d", "black"), 
       cex=c(0.25), 
       file="pdf", height=4, width=10)

