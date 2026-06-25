library(dplyr)
library(readr)
library(stringr)
library(tidyr)
library(ggplot2)
library(magrittr)



# read in/set accessions to get genome names
rolando_genomes <- read.table("/Users/katieemelianova/Desktop/Spartina/thiodiazotropha_mags/rolando_mag_accessions.txt") %>% pull(V1)
huang_genomes <- read.table("/Users/katieemelianova/Desktop/Spartina/thiodiazotropha_mags/huang_mag_accessions.txt") %>% pull(V1)
osvatic_genomes <- read.table("/Users/katieemelianova/Desktop/Spartina/thiodiazotropha_mags/osvatic_mag_accessions.txt") %>% pull(V1)
giani_genomes <- read.table("/Users/katieemelianova/Desktop/Spartina/thiodiazotropha_mags/giani_mag_accessions.txt") %>% pull(V1)
morel_genomes <- read.table("/Users/katieemelianova/Desktop/Spartina/thiodiazotropha_mags/morel_mag_accessions.txt") %>% pull(V1)
petersen_clam <- c("luna_ont_bin1", "lotti_ont_bin1")
ficus_genomes <- c("PIE_T1P1_root_Marsh_MG__3300081559_11",
                   "PIE_T1P1_root_Marsh_MG__3300081559_s3",
                   "PIE_T2P3_root_Marsh_MG__3300077085_6",
                   "PIE_T3P3_root_Marsh_MG__3300077490_s15")

#read in panaroo output and rename colnames to match those in accession files
panaroo <- read_csv("/Users/katieemelianova/Desktop/Spartina/spartina_panaroo/gene_presence_absence.csv")
colnames(panaroo) <- ifelse(startsWith(colnames(panaroo), "GCA"), paste0("GCA_", str_split_i(colnames(panaroo), "_", 2)), colnames(panaroo))


plant_genomes <- c(rolando_genomes, huang_genomes, ficus_genomes)[c(rolando_genomes, huang_genomes, ficus_genomes) %in% colnames(panaroo)]
clam_genomes <- c(osvatic_genomes, giani_genomes, morel_genomes, petersen_clam)[c(osvatic_genomes, giani_genomes, morel_genomes, petersen_clam) %in% colnames(panaroo)]



clam_morethan_plant <- panaroo %>% filter(rowMeans(!is.na(across(all_of(clam_genomes)))) >= 0.95 &
                                     rowMeans(is.na(across(all_of(plant_genomes)))) >= 0.95)

plant_morethan_clam <- panaroo %>% filter(rowMeans(!is.na(across(all_of(plant_genomes)))) >= 0.95 &
                                            rowMeans(is.na(across(all_of(clam_genomes)))) >= 0.95)



clam_morethan_plant$Annotation


