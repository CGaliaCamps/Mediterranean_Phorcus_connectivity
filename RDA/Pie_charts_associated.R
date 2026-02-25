library(ggplot2)
library(dplyr)


setwd("F:/Phorcus/Enviroadapt")

# Create Data
Part <- data.frame(
  variable=c("max_to","min_to"),
  SNPs=c(57,1588))

# Basic piechart
pdf("Part_SNPs_enviro_pie.pdf")
ggplot(Part, aes(x="", y=SNPs, fill=variable)) +
  geom_bar(stat="identity", width=1, color="white") +
  coord_polar("y", start=0) +
  scale_fill_manual(values=c("indianred","steelblue"))+
  theme_void() # remove background, grid, numeric labels
dev.off()

svg("Part_SNPs_enviro_pie.svg")
ggplot(Part, aes(x="", y=SNPs, fill=variable)) +
  geom_bar(stat="identity", width=1, color="white") +
  coord_polar("y", start=0) +
  scale_fill_manual(values=c("indianred","steelblue"))+
  theme_void() # remove background, grid, numeric labels
dev.off()



# Create Data
Ptur <- data.frame(
  variable=c("max_to","min_to","mean_so","range_so"),
  SNPs=c(380,341,330,246))


# Basic piechart
svg("Ptur_SNPs_enviro_pie.svg")
ggplot(Ptur, aes(x="", y=SNPs, fill=variable)) +
  geom_bar(stat="identity", width=1, color="white") +
  coord_polar("y", start=0) +
  scale_fill_manual(values=c("indianred","green4","steelblue","yellow4"))+
  theme_void() # remove background, grid, numeric labels
dev.off()



pdf("Ptur_SNPs_enviro_pie.pdf")
ggplot(Ptur, aes(x="", y=SNPs, fill=variable)) +
  geom_bar(stat="identity", width=1, color="white") +
  coord_polar("y", start=0) +
  scale_fill_manual(values=c("indianred","green4","steelblue","yellow4"))+
  theme_void() # remove background, grid, numeric labels
dev.off()