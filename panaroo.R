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

# separate out plant and clam genomes
plant_panaroo <- panaroo %>% dplyr::select(any_of(c("Gene", "Non-unique Gene name", "Annotation", huang_genomes, rolando_genomes, ficus_genomes)))
clam_panaroo <- panaroo %>% dplyr::select(any_of(c("Gene", "Non-unique Gene name", "Annotation", osvatic_genomes, giani_genomes, morel_genomes, petersen_clam)))



# get number of each genome to calcuate percent in next step
number_of_plant_genomes <- plant_panaroo %>% 
  dplyr::select(-c("Gene", "Non-unique Gene name", "Annotation")) %>%
  ncol()

number_of_clam_genomes <- clam_panaroo %>% 
  dplyr::select(-c("Gene", "Non-unique Gene name", "Annotation")) %>%
  ncol()


plant_panaroo %>% 
  filter(rowSums(is.na(.)) <= (0.2 * number_of_plant_genomes))

clam_panaroo %>% 
  filter(rowSums(is.na(.)) <= (0.2 * number_of_clam_genomes))


