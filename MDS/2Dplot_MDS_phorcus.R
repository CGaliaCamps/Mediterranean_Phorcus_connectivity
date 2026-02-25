if (!require("ggplot2")) {
  install.packages("ggplot2", dependencies = TRUE)
  library(ggplot2)}


setwd("E:/Phorcus/MDS")

MDS_tot_25 <- read.table(file = "MDS_70_NoRare_OnlyChr_biallele_0.05maf_5DP_Phorcus_2sp_bo.mds", 
                      header=TRUE)

metadata <- read.table(file="Phorcus_no_hybrids.txt", header=T)
meta_art <- metadata[metadata$Species=="Part",]
meta_tur <- metadata[metadata$Species=="Ptur",]


MDS_tot_25 <- as.data.frame(MDS_tot_25[order(MDS_tot_25$FID),])
metadata <- metadata[order(metadata$Sample), ]

MDS_tot_25$POP <- metadata$Species
MDS_tot_25$LOC <- metadata$Locality

all(MDS_tot_25$FID == metadata$Sample)

pdf(file="MDS_1vs2_norare_70_Phorcus.pdf", bg = NULL, width = 5, height = 3)
ggplot(MDS_tot_25,aes(x=C1, y=C2, shape=POP, color=POP )) + 
  geom_point(size=5, stroke=1, alpha=0.75) +
  scale_shape_manual(values=c(21,24))+
  scale_color_manual(values=c("grey30", "grey70"))+
    # xlim(values=c(0.265,0.295))+
  # ylim(values=c(-0.05,0.05))+
  theme_classic() +
  theme(legend.position='bottom')
dev.off()  



MDS_art_75 <- read.table(file = "MDS_70_NoRare_OnlyChr_biallele_0.05maf_5DP_Phorcus_art.mds", 
                         header=TRUE)

MDS_art_75 <- MDS_art_75[order(MDS_art_75$FID), ]
meta_art <- meta_art[order(meta_art$Sample), ]

MDS_art_75$POP <- meta_art$Species
MDS_art_75$LOC <- meta_art$Locality

all(MDS_tot_25$FID == metadata$Sample)

pdf(file="MDS_1vs2_norare_70_Part.pdf", bg = NULL, width = 5, height = 5)
ggplot(MDS_art_75,aes(x=C1*-1, y=C2, color=LOC )) + 
  geom_point(size=7, pch=21, stroke=1, alpha=0.75) +
  scale_color_manual(values=c("#FFE75C", "#FE7F01", "#FF6467", "#9F0712", "#32CD32", "orchid2"))+
  # xlim(values=c(0.265,0.295))+
  # ylim(values=c(-0.05,0.05))+
  theme_classic() +
  theme(legend.position='bottom')
dev.off() 

pdf(file="MDS_1vs2_norare_70_Part_ZOOM.pdf", bg = NULL, width = 5, height = 5)
ggplot(MDS_art_75,aes(x=C1*-1, y=C2, color=LOC )) + 
  geom_point(size=7, pch=21, stroke=1, alpha=0.75) +
  scale_color_manual(values=c("#FFE75C", "#FE7F01", "#FF6467", "#9F0712", "#32CD32", "orchid2"))+
   xlim(values=c(-0.02,0.075))+
   ylim(values=c(-0.11,0.055))+
  theme_classic() +
  theme(legend.position='bottom')
dev.off() 



MDS_art_75 <- read.table(file = "MDS_70_NoRare_Mito_biallele_5DP_Phorcus_art.mds", 
                         header=TRUE)

MDS_art_75 <- MDS_art_75[order(MDS_art_75$FID), ]
meta_art <- meta_art[order(meta_art$Sample), ]

MDS_art_75$POP <- meta_art$Species
MDS_art_75$LOC <- meta_art$Locality

all(MDS_tot_25$FID == metadata$Sample)

pdf(file="MDS_1vs2_norare_mito_70_Part.pdf", bg = NULL, width = 5, height = 5)
ggplot(MDS_art_75,aes(x=C1*-1, y=C2, color=LOC )) + 
  geom_point(size=7, pch=21, stroke=1, alpha=0.75) +
  scale_color_manual(values=c("#FFE75C", "#FE7F01", "#FF6467", "red2", "#32CD32", "orchid2"))+
  # xlim(values=c(0.265,0.295))+
  # ylim(values=c(-0.05,0.05))+
  theme_classic() +
  theme(legend.position='bottom')
dev.off() 


pdf(file="MDS_1vs2_norare_mito_70_Part_ZOOM.pdf", bg = NULL, width = 5, height = 5)
ggplot(MDS_art_75,aes(x=C1*-1, y=C2, color=LOC )) + 
  geom_point(size=7, pch=21, stroke=1, alpha=0.75) +
  scale_color_manual(values=c("#FFE75C", "#FE7F01", "#FF6467", "red2", "#32CD32", "orchid2"))+
  xlim(values=c(0.018,0.045))+
  ylim(values=c(-0.035,0.015))+
  theme_classic() +
  theme(legend.position='bottom')
dev.off() 





MDS_tur_75 <- read.table(file = "MDS_70_NoRare_OnlyChr_biallele_0.05maf_5DP_Phorcus_tur.mds", 
                         header=TRUE)

MDS_tur_75 <- MDS_tur_75[order(MDS_tur_75$FID), ]
meta_tur <- meta_tur[order(meta_tur$Sample), ]

MDS_tur_75$POP <- meta_tur$Species
MDS_tur_75$LOC <- meta_tur$Locality

all(MDS_tot_25$FID == metadata$Sample)

pdf(file="MDS_1vs2_norare_70_Ptur.pdf", bg = NULL, width = 5, height = 5)
ggplot(MDS_tur_75,aes(x=C1*-1, y=C2, color=LOC )) + 
  geom_point(size=7,  pch=24, stroke=1, alpha=0.75) +
  # xlim(values=c(0.265,0.295))+
  # ylim(values=c(-0.05,0.05))+
  theme_classic() +
  scale_color_manual(values=c("skyblue1", "steelblue4", "navy", "#FFE75C", "#903B14", "#FFB93B","#FF6467", "red2", "#32CD32","#663399"))+
  theme(legend.position='bottom')
dev.off() 

pdf(file="MDS_1vs2_norare_70_Ptur_ZOOM.pdf", bg = NULL, width = 5, height = 5)
ggplot(MDS_tur_75,aes(x=C1*-1, y=C2, color=LOC )) + 
  geom_point(size=7,  pch=24, stroke=1, alpha=0.75) +
  xlim(values=c(0.035,0.105))+
  ylim(values=c(-0.05,0.03))+
  theme_classic() +
  scale_color_manual(values=c("skyblue1", "steelblue4", "navy", "#FFE75C", "#903B14", "#FFB93B","#FF6467", "red2", "#32CD32","#663399"))+
  theme(legend.position='bottom')
dev.off()


MDS_tur_75 <- read.table(file = "MDS_70_NoRare_Mito_biallele_5DP_Phorcus_tur.mds", 
                         header=TRUE)

MDS_tur_75 <- MDS_tur_75[order(MDS_tur_75$FID), ]
meta_tur <- meta_tur[order(meta_tur$Sample), ]

MDS_tur_75$POP <- meta_tur$Species
MDS_tur_75$LOC <- meta_tur$Locality

all(MDS_tot_25$FID == metadata$Sample)

pdf(file="MDS_1vs2_norare_mito_70_Ptur.pdf", bg = NULL, width = 5, height = 5)
ggplot(MDS_tur_75,aes(x=C1*-1, y=C2, color=LOC )) + 
  geom_point(size=7,  pch=24, stroke=1, alpha=0.75) +
  # xlim(values=c(0.265,0.295))+
  # ylim(values=c(-0.05,0.05))+
  theme_classic() +
  scale_color_manual(values=c("skyblue1", "steelblue4", "navy", "#FFE75C", "#903B14", "#FFB93B","#FF6467", "#9F0712", "#32CD32","#663399"))+
  theme(legend.position='bottom')
dev.off() 

pdf(file="MDS_1vs2_norare_mito_70_Ptur_ZOOM.pdf", bg = NULL, width = 5, height = 5)
ggplot(MDS_tur_75,aes(x=C1*-1, y=C2, color=LOC )) + 
  geom_point(size=7,  pch=24, stroke=1, alpha=0.75) +
  xlim(values=c(-0.005,0.03))+
  ylim(values=c(-0.015,0.025))+
  theme_classic() +
  scale_color_manual(values=c("skyblue1", "steelblue4", "navy", "#FFE75C", "#903B14", "#FFB93B","#FF6467", "#9F0712", "#32CD32","#663399"))+
  theme(legend.position='bottom')
dev.off()

