#!/usr/bin/env bash
set -euo pipefail

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$script_dir/../VCFs"

rm -f Chagyrskaya8.hg19.chr7.vcf.gz.tbi
rm -f Chagyrskaya8.hg19.chr15.vcf.gz.tbi

gunzip -f Chagyrskaya8.hg19.chr7.vcf.gz
gunzip -f Chagyrskaya8.hg19.chr15.vcf.gz

bgzip -f Chagyrskaya8.hg19.chr7.vcf
bgzip -f Chagyrskaya8.hg19.chr15.vcf

tabix -f -p vcf Chagyrskaya8.hg19.chr7.vcf.gz
tabix -f -p vcf Chagyrskaya8.hg19.chr15.vcf.gz

bcftools view -h Chagyrskaya8.hg19.chr7.vcf.gz >/dev/null
bcftools view -h Chagyrskaya8.hg19.chr15.vcf.gz >/dev/null

echo "DONE: Chagyrskaya8 VCFs re-bgzipped and re-indexed"
