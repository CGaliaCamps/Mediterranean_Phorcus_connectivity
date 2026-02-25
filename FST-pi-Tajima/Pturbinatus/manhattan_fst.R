install.packages("CMplot")
library("CMplot")
source("https://raw.githubusercontent.com/YinLiLin/CMplot/master/R/CMplot.r")
library("dplyr")
library("scales")


setwd("E:/Phorcus/FST_pi_TajimaD")
options(scipen=999)


#### global FST ####
#### llegir dades ####

df1 <- read.table(file="PartvsPtur_fst_10000.windowed.weir.fst", 
                  sep = "\t", header=TRUE)

#### converteix cada dataset a un fitxer independent ####
df1bo <- df1[,c(1,2,5)]
df1bo <- cbind(df1bo, "SNP"= 1:nrow(df1bo)) 
df1bo <- df1bo %>% select(SNP, everything())
df1bo$SNP <- as.character(df1bo$SNP)
colnames(df1bo) <- c("SNP", "chr", "position", "Part vs. Ptur FST")
head(df1bo)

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
    



df1 <- read.table(file="Part_EvsW_fst_10000.windowed.weir.fst", 
                  sep = "\t", header=TRUE)

#### converteix cada dataset a un fitxer independent ####
df1bo <- df1[,c(1,2,5)]
df1bo <- cbind(df1bo, "SNP"= 1:nrow(df1bo)) 
df1bo <- df1bo %>% select(SNP, everything())
df1bo$SNP <- as.character(df1bo$SNP)
colnames(df1bo) <- c("SNP", "chr", "position", "Part E vs. W FST")
head(df1bo)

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





df1 <- read.table(file="Ptur_EvsW_fst_10000.windowed.weir.fst", 
                  sep = "\t", header=TRUE)

#### converteix cada dataset a un fitxer independent ####
df1bo <- df1[,c(1,2,5)]
df1bo <- cbind(df1bo, "SNP"= 1:nrow(df1bo)) 
df1bo <- df1bo %>% select(SNP, everything())
df1bo$SNP <- as.character(df1bo$SNP)
colnames(df1bo) <- c("SNP", "chr", "position", "Ptur E vs. W FST")
head(df1bo)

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



