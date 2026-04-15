#!/usr/bin/env bash
set -euo pipefail

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
mkdir -p "$script_dir/../VCFs"
cd "$script_dir/../VCFs"

# Requirements: wget, bgzip (htslib), tabix (htslib)
command -v wget   >/dev/null 2>&1 || { echo "ERROR: wget not found"; exit 1; }
command -v bgzip  >/dev/null 2>&1 || { echo "ERROR: bgzip not found (htslib)"; exit 1; }
command -v tabix  >/dev/null 2>&1 || { echo "ERROR: tabix not found (htslib)"; exit 1; }

###############################################################################
# Altai Neandertal
###############################################################################
wget -c https://cdna.eva.mpg.de/neandertal/Vindija/VCF/Altai/chr7_mq25_mapab100.vcf.gz \
  && mv chr7_mq25_mapab100.vcf.gz AltaiNeandertal.hg19.chr7.vcf.gz \
  && bgzip -t AltaiNeandertal.hg19.chr7.vcf.gz

wget -c https://cdna.eva.mpg.de/neandertal/Vindija/VCF/Altai/chr7_mq25_mapab100.vcf.gz.tbi \
  && mv chr7_mq25_mapab100.vcf.gz.tbi AltaiNeandertal.hg19.chr7.vcf.gz.tbi \
  && tabix -l AltaiNeandertal.hg19.chr7.vcf.gz >/dev/null

wget -c https://cdna.eva.mpg.de/neandertal/Vindija/VCF/Altai/chr15_mq25_mapab100.vcf.gz \
  && mv chr15_mq25_mapab100.vcf.gz AltaiNeandertal.hg19.chr15.vcf.gz \
  && bgzip -t AltaiNeandertal.hg19.chr15.vcf.gz

wget -c https://cdna.eva.mpg.de/neandertal/Vindija/VCF/Altai/chr15_mq25_mapab100.vcf.gz.tbi \
  && mv chr15_mq25_mapab100.vcf.gz.tbi AltaiNeandertal.hg19.chr15.vcf.gz.tbi \
  && tabix -l AltaiNeandertal.hg19.chr15.vcf.gz >/dev/null

###############################################################################
# Vindija 33.19
###############################################################################
wget -c https://cdna.eva.mpg.de/neandertal/Vindija/VCF/Vindija33.19/chr7_mq25_mapab100.vcf.gz \
  && mv chr7_mq25_mapab100.vcf.gz Vindija33.19.hg19.chr7.vcf.gz \
  && bgzip -t Vindija33.19.hg19.chr7.vcf.gz

wget -c https://cdna.eva.mpg.de/neandertal/Vindija/VCF/Vindija33.19/chr7_mq25_mapab100.vcf.gz.tbi \
  && mv chr7_mq25_mapab100.vcf.gz.tbi Vindija33.19.hg19.chr7.vcf.gz.tbi \
  && tabix -l Vindija33.19.hg19.chr7.vcf.gz >/dev/null

wget -c https://cdna.eva.mpg.de/neandertal/Vindija/VCF/Vindija33.19/chr15_mq25_mapab100.vcf.gz \
  && mv chr15_mq25_mapab100.vcf.gz Vindija33.19.hg19.chr15.vcf.gz \
  && bgzip -t Vindija33.19.hg19.chr15.vcf.gz

wget -c https://cdna.eva.mpg.de/neandertal/Vindija/VCF/Vindija33.19/chr15_mq25_mapab100.vcf.gz.tbi \
  && mv chr15_mq25_mapab100.vcf.gz.tbi Vindija33.19.hg19.chr15.vcf.gz.tbi \
  && tabix -l Vindija33.19.hg19.chr15.vcf.gz >/dev/null

###############################################################################
# Chagyrskaya 8
###############################################################################
wget -c https://ftp.eva.mpg.de/neandertal/Chagyrskaya/VCF/chr7.noRB.vcf.gz \
  && mv chr7.noRB.vcf.gz Chagyrskaya8.hg19.chr7.vcf.gz \
  && bgzip -t Chagyrskaya8.hg19.chr7.vcf.gz

wget -c https://ftp.eva.mpg.de/neandertal/Chagyrskaya/VCF/chr7.noRB.vcf.gz.tbi \
  && mv chr7.noRB.vcf.gz.tbi Chagyrskaya8.hg19.chr7.vcf.gz.tbi \
  && tabix -l Chagyrskaya8.hg19.chr7.vcf.gz >/dev/null

wget -c https://ftp.eva.mpg.de/neandertal/Chagyrskaya/VCF/chr15.noRB.vcf.gz \
  && mv chr15.noRB.vcf.gz Chagyrskaya8.hg19.chr15.vcf.gz \
  && bgzip -t Chagyrskaya8.hg19.chr15.vcf.gz

wget -c https://ftp.eva.mpg.de/neandertal/Chagyrskaya/VCF/chr15.noRB.vcf.gz.tbi \
  && mv chr15.noRB.vcf.gz.tbi Chagyrskaya8.hg19.chr15.vcf.gz.tbi \
  && tabix -l Chagyrskaya8.hg19.chr15.vcf.gz >/dev/null

###############################################################################
# Denisova 3
###############################################################################
wget -c https://cdna.eva.mpg.de/neandertal/Vindija/VCF/Denisova/chr7_mq25_mapab100.vcf.gz \
  && mv chr7_mq25_mapab100.vcf.gz Denisova3.hg19.chr7.vcf.gz \
  && bgzip -t Denisova3.hg19.chr7.vcf.gz

wget -c https://cdna.eva.mpg.de/neandertal/Vindija/VCF/Denisova/chr7_mq25_mapab100.vcf.gz.tbi \
  && mv chr7_mq25_mapab100.vcf.gz.tbi Denisova3.hg19.chr7.vcf.gz.tbi \
  && tabix -l Denisova3.hg19.chr7.vcf.gz >/dev/null

wget -c https://cdna.eva.mpg.de/neandertal/Vindija/VCF/Denisova/chr15_mq25_mapab100.vcf.gz \
  && mv chr15_mq25_mapab100.vcf.gz Denisova3.hg19.chr15.vcf.gz \
  && bgzip -t Denisova3.hg19.chr15.vcf.gz

wget -c https://cdna.eva.mpg.de/neandertal/Vindija/VCF/Denisova/chr15_mq25_mapab100.vcf.gz.tbi \
  && mv chr15_mq25_mapab100.vcf.gz.tbi Denisova3.hg19.chr15.vcf.gz.tbi \
  && tabix -l Denisova3.hg19.chr15.vcf.gz >/dev/null

###############################################################################
# Denisova 25
###############################################################################
wget -c https://cdna.eva.mpg.de/denisova/Den25/VCF/chr7.Den25.L35MQ25.B30.map35_100.vcf.gz \
  && mv chr7.Den25.L35MQ25.B30.map35_100.vcf.gz Denisova25.hg19.chr7.vcf.gz \
  && bgzip -t Denisova25.hg19.chr7.vcf.gz

wget -c https://cdna.eva.mpg.de/denisova/Den25/VCF/chr7.Den25.L35MQ25.B30.map35_100.vcf.gz.tbi \
  && mv chr7.Den25.L35MQ25.B30.map35_100.vcf.gz.tbi Denisova25.hg19.chr7.vcf.gz.tbi \
  && tabix -l Denisova25.hg19.chr7.vcf.gz >/dev/null

wget -c https://cdna.eva.mpg.de/denisova/Den25/VCF/chr15.Den25.L35MQ25.B30.map35_100.vcf.gz \
  && mv chr15.Den25.L35MQ25.B30.map35_100.vcf.gz Denisova25.hg19.chr15.vcf.gz \
  && bgzip -t Denisova25.hg19.chr15.vcf.gz

wget -c https://cdna.eva.mpg.de/denisova/Den25/VCF/chr15.Den25.L35MQ25.B30.map35_100.vcf.gz.tbi \
  && mv chr15.Den25.L35MQ25.B30.map35_100.vcf.gz.tbi Denisova25.hg19.chr15.vcf.gz.tbi \
  && tabix -l Denisova25.hg19.chr15.vcf.gz >/dev/null

###############################################################################
# Ust'-Ishim
###############################################################################
wget -c https://cdna.eva.mpg.de/neandertal/Vindija/VCF/Ust_Ishim/chr7_mq25_mapab100.vcf.gz \
  && mv chr7_mq25_mapab100.vcf.gz UstIshim.hg19.chr7.vcf.gz \
  && bgzip -t UstIshim.hg19.chr7.vcf.gz

wget -c https://cdna.eva.mpg.de/neandertal/Vindija/VCF/Ust_Ishim/chr7_mq25_mapab100.vcf.gz.tbi \
  && mv chr7_mq25_mapab100.vcf.gz.tbi UstIshim.hg19.chr7.vcf.gz.tbi \
  && tabix -l UstIshim.hg19.chr7.vcf.gz >/dev/null

wget -c https://cdna.eva.mpg.de/neandertal/Vindija/VCF/Ust_Ishim/chr15_mq25_mapab100.vcf.gz \
  && mv chr15_mq25_mapab100.vcf.gz UstIshim.hg19.chr15.vcf.gz \
  && bgzip -t UstIshim.hg19.chr15.vcf.gz

wget -c https://cdna.eva.mpg.de/neandertal/Vindija/VCF/Ust_Ishim/chr15_mq25_mapab100.vcf.gz.tbi \
  && mv chr15_mq25_mapab100.vcf.gz.tbi UstIshim.hg19.chr15.vcf.gz.tbi \
  && tabix -l UstIshim.hg19.chr15.vcf.gz >/dev/null

echo "DONE"
ls -lh *.vcf.gz *.tbi
