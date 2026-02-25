if (!require("vcfR")) {
  install.packages("vcfR", dependencies = TRUE)
  library(vcfR)
}
if (!require("adegenet")) {
  install.packages("adegenet", dependencies = TRUE)
  library(adegenet)
}
if (!require("hierfstat")) {
  install.packages("hierfstat", dependencies = TRUE)
  library(hierfstat)
}
if (!require("RColorBrewer")) {
  install.packages("RColorBrewer", dependencies = TRUE)
  library(RColorBrewer)
}
if (!require("gplots")) {
  install.packages("gplots", dependencies = TRUE)
  library(gplots)
}
if (!require("ggplot2")) {
  install.packages("ggplot2", dependencies = TRUE)
  library(ggplot2)
}
if (!require("vegan")) {
  install.packages("vegan", dependencies = TRUE)
  library(vegan)
} 
if (!require("poppr")) {
  install.packages("poppr", dependencies = TRUE)
  library(poppr)
}
if (!require("pegas")) {
  install.packages("pegas", dependencies = TRUE)
  library(pegas)
}
if (!require("psych")) {
  install.packages("psych", dependencies = TRUE)
  library(psych)
}

if (!require("dplyr")) {
  install.packages("dplyr", dependencies = TRUE)
  library(dplyr)
}

setwd("E:/Phorcus/Enviroadapt")

###Primer llegim els fitxers####
gnl <- read.PLINK("70_NoRare_OnlyChr_biallele_0.05maf_5DP_Phorcus_tur.plink.ped.raw", parallel = F)
gn <- as.data.frame(gnl)
env4 <- read.table("Ptur_samples_coordinates.txt", sep = "\t",header=T)
env4 <- arrange(env4,Sample)
gn <- arrange(gn,row.names(gn))
metadata <- env4[,c(1:3)]
metadata <- arrange(metadata,Sample)
env4 <- env4[,-1]

cor(env4[, c("max_to", "min_to", "mean_to", "range_to", "max_so", "min_so", "mean_so", "range_so")])


####imputar NA####
sum(is.na(gn))
gen.imp <- apply(gn, 2, function(x) replace(x, is.na(x), as.numeric(names(which.max(table(x))))))
sum(is.na(gen.imp))

sty.rda <- rda(gen.imp ~
                 max_to + min_to + 
                 mean_so + range_so + #Effects we are interested with
                 Condition(lat*lon), #Covariates
               data=env4, scale=T)        

summary(sty.rda)##AQUI ES VEUEN ELS % de variabilitat explicats pel RDA Buscar: accumulated constrained eigenvalues, els necessitarem per despr?s
scores(sty.rda, display = "reg")

summary(eigenvals(sty.rda, model = "constrained")) #es veuen els % de cada eix
pdf("Phorcus_tur_eigenvalues_RDA.pdf")
screeplot(sty.rda) # els % de cada eix gràfic
dev.off()

####treure tests per veure si l'RDA és significatiu en general i per cada eix####
# signif.full <- anova.cca(sty.rda, parallel=getOption("mc.cores")) # default is permutation=999 PER veure si el model es significatiu
# write.table(signif.full,file="Phorcus_tur_model_anova_fullaxes_RDA.txt", sep="\t")
# signif.axis <- anova.cca(sty.rda, by="axis", parallel=getOption("mc.cores")) # PER veure si cada eix del model es significatiu
# write.table(signif.axis,file="Phorcus_tur_anova_eachaxis_RDA.txt", sep="\t")
#vif.cca(sty.rda) #

rdaplot$biplot

####Plotejar els RDA per individu####
library(tibble)

arrows <- scores(sty.rda, display = "bp", scaling = 2) %>% # treure la info del les fletxes
  as.data.frame()
write.table(arrows,file="Phorcus_tur_envs_asso_RDA.txt", sep="\t")


rdaplot <- scores(sty.rda, display = "sites", scaling = 2) %>% # treure la info dels indvs
   as.data.frame() %>%
   rownames_to_column("Sample")
rdaplot$Sample <- gsub("Pturb", "Ptur", rdaplot$Sample)
rdaplot <- arrange(rdaplot,Sample)
rdaplot$Pop <- metadata$Locality

head(rdaplot)

colnames(rdaplot) <- c("Sample", "RDA1","RDA2", "Pop") # canviar nom a columnes RDA

##colors del teu plot per cada pop

#plots correlatius dels primers 4 eixos
pdf("Phorcus_tur_RDA_1vs2.pdf", width = 6, height = 6)
ggplot(data = rdaplot, aes(x = RDA1, y = RDA2))+
  geom_point(data = rdaplot,  size = 8,  aes(color = Pop),pch=24, stroke=1)+
  geom_segment(data = arrows, aes(x = 0, xend = 15*RDA1, y = 0, yend = 15*RDA2),
               arrow = arrow(length = unit(0.3, "cm")), colour = "steelblue", cex=1) +
  geom_hline(yintercept = 0, lty = "dotted", color="grey", cex=1) + geom_vline(xintercept = 0, 
                                                                               lty = "dotted", color="grey", cex=1) +
  geom_text(data = arrows, aes(x= 15.1*RDA1, y = 15.1*RDA2, label = rownames(arrows)), 
            size = 7, hjust = 0.5)+
  #geom_text(data = prdav, aes(x = RDA1, y = RDA2, label = rownames(prdav)), 
  #         size = 2.5, col = "black", hjust = 1.2)+
  scale_color_manual(values=c("skyblue1", "steelblue4", "navy", "#FFE75C", "#903B14", "#FFB93B","#FF6467", "red2", "#32CD32","#663399"))+
  theme_classic()+
  labs(x = paste("RDA1 (", round(summary(sty.rda)$cont$importance[2,1]*100, 2), "%)", sep = ""), y = paste("RDA2 (", round(summary(sty.rda)$cont$importance[2,2]*100, 2), "%)", sep = ""))+
  theme(panel.grid.major = element_blank(), panel.grid.minor = element_blank()) +
  theme(axis.text = element_text(colour = "black", size = 12, face = "bold")) +
  theme(axis.title = element_text(size = 16, colour = "black", family = "Helvetica", face = "bold"))
dev.off()

pdf("Phorcus_tur_RDA_2vs3.pdf", width = 7, height = 7)
ggplot(data = rdaplot, aes(x = RDA2, y = RDA3))+
  geom_point(data = rdaplot,  size = 8,  aes(color = Pop), alpha=0.3)+
  geom_segment(data = arrows, aes(x = 0, xend = 15*RDA2, y = 0, yend = 15*RDA3),
               arrow = arrow(length = unit(0.3, "cm")), colour = "steelblue", cex=1) +
  geom_hline(yintercept = 0, lty = "dotted", color="grey", cex=1) + geom_vline(xintercept = 0,
                                                                               lty = "dotted", color="grey", cex=1) +
  geom_text(data = arrows, aes(x= 15.1*RDA2, y = 15.1*RDA3, label = rownames(arrows)),
            size = 5, hjust = 0.5)+
  #geom_text(data = prdav, aes(x = RDA1, y = RDA2, label = rownames(prdav)),
  #         size = 2.5, col = "black", hjust = 1.2)+
  scale_color_manual(values=c("skyblue1", "steelblue4", "navy", "#FFE75C", "#903B14", "#FFB93B","#FF6467", "red2", "#32CD32","#663399"))+
  theme_classic()+
  labs(x = paste("RDA2 (", round(summary(sty.rda)$cont$importance[2,2]*100, 2), "%)", sep = ""),
       y = paste("RDA3 (", round(summary(sty.rda)$cont$importance[2,3]*100, 2), "%)", sep = ""))+
  theme(panel.grid.major = element_blank(), panel.grid.minor = element_blank()) +
  theme(axis.text = element_text(colour = "black", size = 12, face = "bold")) +
  theme(axis.title = element_text(size = 16, colour = "black", family = "Helvetica", face = "bold"))
dev.off()

# pdf("Chr16_RDA_3vs4.pdf", width = 6, height = 3)
# ggplot(data = rdaplot, aes(x = RDA3, y = RDA4))+
#   geom_point(data = rdaplot, pch = 21, size = 8, aes(fill = Pop, shape=Pop, alpha=1))+
#   geom_segment(data = arrows, aes(x = 0, xend = 15*RDA3, y = 0, yend = 15*RDA4),
#                arrow = arrow(length = unit(0.3, "cm")), colour = "steelblue", cex=1) +
#   geom_hline(yintercept = 0, lty = "dotted", color="grey", cex=1) + geom_vline(xintercept = 0,
#                                                                                lty = "dotted", color="grey", cex=1) +
#   geom_text(data = arrows, aes(x= 15.1*RDA3, y = 15.1*RDA4, label = rownames(arrows)),
#             size = 5, hjust = 0.5)+
#   #geom_text(data = prdav, aes(x = RDA1, y = RDA2, label = rownames(prdav)),
#   #         size = 2.5, col = "black", hjust = 1.2)+
#   scale_fill_manual(values=mycol, labels=c("AGA","AU","BAR","BLA","BRA","CA","FE","HK","KN","MIS","NC","OKI","PE","SAK","SC","TE","VIL","WAK"))+
#   theme_classic()+
#   labs(x = paste("RDA3 (", round(summary(sty.rda)$cont$importance[2,3]*100, 2), "%)", sep = ""),
#        y = paste("RDA4 (", round(summary(sty.rda)$cont$importance[2,4]*100, 2), "%)", sep = ""))+
#   theme(panel.grid.major = element_blank(), panel.grid.minor = element_blank()) +
#   theme(axis.text = element_text(colour = "black", size = 12, face = "bold")) +
#   theme(axis.title = element_text(size = 16, colour = "black", family = "Helvetica", face = "bold"))
# dev.off()

####Identificarem els SNPs candidats####
load.rda <- scores(sty.rda, choices=c(1:3), display="species")

hist(load.rda[,1], main="Loadings on RDA1") #cand de l'eix 1
hist(load.rda[,2], main="Loadings on RDA2") #cand de l'eix 2
hist(load.rda[,3], main="Loadings on RDA2") #cand de l'eix 2


outliers <- function(x,z){
  lims <- mean(x) + c(-1, 1) * z * sd(x)     # find loadings +/-z sd from mean loading
  x[x < lims[1] | x > lims[2]]               # locus names in these tails
}

cand1 <- outliers(load.rda[,1],3) # numero outliers a cada eix
cand2 <- outliers(load.rda[,2],3) #
cand3 <- outliers(load.rda[,3],3) #

ncand <- length(cand1) + length(cand2) + length(cand3)
ncand

cand1 <- cbind.data.frame(rep(1,times=length(cand1)), names(cand1), unname(cand1)) #definir els SNPs a cada eix
cand2 <- cbind.data.frame(rep(2,times=length(cand2)), names(cand2), unname(cand2))
cand3 <- cbind.data.frame(rep(2,times=length(cand3)), names(cand3), unname(cand3))

colnames(cand1) <- colnames(cand2)<- colnames(cand3)<- c("axis","snp","loading")

cand <- rbind(cand1, cand2, cand3) #concatenar els SNPs candidats
cand$snp <- as.character(cand$snp)

foo <- matrix(nrow=(ncand), ncol=4)  # 6 columns for 6 predictors
colnames(foo) <- c("max_to", "min_to",  
                   "mean_so", "rangeso" )

for (i in 1:length(cand$snp)) {
  nam <- cand[i,2]
  snp.gen <- gen.imp[,nam]
  foo[i,] <- apply(env4[,c(9:10, 7:8)],2,function(x) cor(x,snp.gen))
}

cand <- cbind.data.frame(cand,foo)
head(cand)
cand <- cand[!duplicated(cand$snp),] #elimina candidate duplicats

####dona a cada SNP candidat la seva variable amb la que es correlaciona i el seu grau de correlació####
for (i in 1:length(cand$snp)) { #concatena a cada SNP les variables i la correlació amb aquest
  bar <- cand[i,]
  cand[i,8] <- names(which.max(abs(bar[4:7]))) # gives the variable
  cand[i,9] <- max(abs(bar[4:7]))              # gives the correlation
}

colnames(cand)[8] <- "predictor"
colnames(cand)[9] <- "correlation"

table(cand$predictor)
write.table(cand,file="Phorcus_tur_Candidate_4eixos.txt", sep="\t")

####prepara el fitxer per fer el plot####
sel <- cand$snp
env <- cand$predictor
#env[env=="meanto"] <- 'orangered4'
# env[env=="meanso"] <- '#1f78b4'
#  env[env=="rangeto"] <- 'orangered1'
#   env[env=="rangeso"] <- '#a6cee3'
#    env[env=="si"] <- '#33a02c'
#     env[env=="o2"] <- 'grey25'
#      env[env=="spco2"] <- 'grey50'

# color by predictor:
col.pred <- rownames(sty.rda$CCA$v) # pull the SNP names

for (i in 1:length(sel)) {           # color code candidate SNPs
  foo <- match(sel[i],col.pred)
  col.pred[foo] <- env[i]
}

col.pred[grep("OV",col.pred)] <- 'non-candidate' # non-candidate SNPs
empty <- col.pred
empty[grep("white",empty)] <- rgb(0,1,0, alpha=0) # transparent
empty.outline <- ifelse(empty=="#00FF0000","#00FF0000","grey")
bg <- c('indianred','steelblue','orange2',"grey95",'navy') #c("Mean_sal","Mean_Temp","non-candidate","CO2","Range_Sal","Range_Temp","Si","O2"))+
bg_col <- c('black','black','black',"NA",'black')

colors <- as.data.frame(col.pred)
col.pred <- as.vector(col.pred)

candplot <- scores(sty.rda, display = "species", scaling = 2) %>% # treure la info dels indvs
  as.data.frame() %>%
  rownames_to_column("Sample")

candplot<- cbind(candplot, colors)
head(candplot)
colnames(candplot) <- c("SNP", "RDA1","RDA2", "cand")

order <- c("max_to", "min_to", 
           "mean_so", "range_so")

top <- candplot[grep("non-candidate", candplot$cand),]
bottom <- candplot[-grep("candidate", candplot$cand),]
bottom <- bottom[order(match(bottom$cand,order)),]
candplot <- rbind(top, bottom)

tail(candplot)

pdf("Phorcus_tur_RDA_1vs2_candidate.pdf", width = 7, height = 7)
ggplot(data = candplot, aes(x = RDA1, y = RDA2))+
  geom_point(data = candplot, pch = 21, size = 4, aes(color=cand, fill=cand, alpha=1))+
  geom_segment(data = arrows, aes(x = 0, xend = 0.4*RDA1, y = 0, yend = 0.4*RDA2),
               arrow = arrow(length = unit(0.3, "cm")), colour = "steelblue", cex=1) +
  geom_hline(yintercept = 0, lty = "dotted", color="grey", cex=1) + geom_vline(xintercept = 0,
                                                                               lty = "dotted", color="grey", cex=1) +
  geom_text(data = arrows, aes(x= 0.35*RDA1, y = 0.35*RDA2, label = rownames(arrows)),
            size = 5, hjust = 0.5)+
  # geom_text(data = candplot, aes(x = RDA1, y = RDA2, label = rownames(candplot)),
  #        size = 2.5, col = "black", hjust = 1.2)+
  scale_fill_manual(values=bg)+
  scale_color_manual(values=bg_col)+
  theme_classic()+
  labs(x = paste("RDA1 (", round(summary(sty.rda)$cont$importance[2,1]*100, 2), "%)", sep = ""),
       y = paste("RDA2 (", round(summary(sty.rda)$cont$importance[2,2]*100, 2), "%)", sep = ""))+
  theme(panel.grid.major = element_blank(), panel.grid.minor = element_blank()) +
  theme(axis.text = element_text(colour = "black", size = 12, face = "bold")) +
  theme(axis.title = element_text(size = 16, colour = "black", family = "Helvetica", face = "bold"))

dev.off()


pdf("Phorcus_tur_RDA_2vs3_candidate.pdf", width = 7, height = 7)
ggplot(data = candplot, aes(x = RDA2, y = RDA3))+
  geom_point(data = candplot, pch = 21, size = 4, aes(color=cand, fill=cand, alpha=1))+
  geom_segment(data = arrows, aes(x = 0, xend = 0.4*RDA2, y = 0, yend = 0.4*RDA3),
               arrow = arrow(length = unit(0.3, "cm")), colour = "steelblue", cex=1) +
  geom_hline(yintercept = 0, lty = "dotted", color="grey", cex=1) + geom_vline(xintercept = 0,
                                                                               lty = "dotted", color="grey", cex=1) +
  geom_text(data = arrows, aes(x= 0.35*RDA2, y = 0.35*RDA3, label = rownames(arrows)),
            size = 5, hjust = 0.5)+
  #geom_text(data = candplot, aes(x = RDA1, y = RDA2, label = rownames(candplot)),
  #        size = 2.5, col = "black", hjust = 1.2)+
  scale_fill_manual(values=bg)+
  scale_color_manual(values=bg_col)+
  theme_classic()+
  labs(x = paste("RDA2 (", round(summary(sty.rda)$cont$importance[2,2]*100, 2), "%)", sep = ""),
       y = paste("RDA3 (", round(summary(sty.rda)$cont$importance[2,3]*100, 2), "%)", sep = ""))+
  theme(panel.grid.major = element_blank(), panel.grid.minor = element_blank()) +
  theme(axis.text = element_text(colour = "black", size = 12, face = "bold")) +
  theme(axis.title = element_text(size = 16, colour = "black", family = "Helvetica", face = "bold"))
dev.off()
# 
# pdf("Chr16_RDA_3vs4_candidate.pdf", width = 7, height = 7)
#       ggplot(data = candplot, aes(x = RDA3, y = RDA4))+
#         geom_point(data = candplot, pch = 21, size = 4, aes(color=candplot$cand, fill=candplot$cand, alpha=1))+
#         geom_segment(data = arrows, aes(x = 0, xend = 0.4*RDA3, y = 0, yend = 0.4*RDA4),
#                      arrow = arrow(length = unit(0.3, "cm")), colour = "steelblue", cex=1) +
#         geom_hline(yintercept = 0, lty = "dotted", color="grey", cex=1) + geom_vline(xintercept = 0,
#                      lty = "dotted", color="grey", cex=1) +
#         geom_text(data = arrows, aes(x= 0.35*RDA3, y = 0.35*RDA4, label = rownames(arrows)),
#                      size = 5, hjust = 0.5)+
#        #geom_text(data = candplot, aes(x = RDA1, y = RDA2, label = rownames(candplot)),
#             #        size = 2.5, col = "black", hjust = 1.2)+
#         scale_fill_manual(values=bg,labels=c("Mean_sal","Mean_Temp","non-candidate","CO2","Range_Sal","Range_Temp","Si","O2"))+
#         scale_color_manual(values=bg_col)+
#          theme_classic()+
#                      labs(x = paste("RDA3 (", round(summary(sty.rda)$cont$importance[2,3]*100, 2), "%)", sep = ""),
#                      y = paste("RDA4 (", round(summary(sty.rda)$cont$importance[2,4]*100, 2), "%)", sep = ""))+
#         theme(panel.grid.major = element_blank(), panel.grid.minor = element_blank()) +
#         theme(axis.text = element_text(colour = "black", size = 12, face = "bold")) +
#         theme(axis.title = element_text(size = 16, colour = "black", family = "Helvetica", face = "bold"))
# dev.off()


