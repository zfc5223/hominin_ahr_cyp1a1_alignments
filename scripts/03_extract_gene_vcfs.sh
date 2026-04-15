#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SAMPLES="${PROJECT_DIR}/metadata/samples.tsv"
ANN_DIR="${PROJECT_DIR}/results/annotations"
VCF_DIR="${PROJECT_DIR}/VCFs"
OUT_DIR="${PROJECT_DIR}/results/gene_vcfs"
LOG_DIR="${PROJECT_DIR}/results/logs"

mkdir -p "${OUT_DIR}" "${LOG_DIR}"

command -v bcftools >/dev/null 2>&1 || { echo "ERROR: bcftools not found"; exit 1; }
command -v tabix >/dev/null 2>&1 || { echo "ERROR: tabix not found"; exit 1; }

[[ -f "${ANN_DIR}/AHR.cds.exons.bed" ]] || { echo "ERROR: missing ${ANN_DIR}/AHR.cds.exons.bed"; exit 1; }
[[ -f "${ANN_DIR}/CYP1A1.cds.exons.bed" ]] || { echo "ERROR: missing ${ANN_DIR}/CYP1A1.cds.exons.bed"; exit 1; }

while read -r sample chr7_vcf chr15_vcf
do
    [[ "${sample}" == "sample" ]] && continue
    [[ -z "${sample}" ]] && continue

    echo "[INFO] extracting CDS VCFs for ${sample}"

    bcftools view \
        -R "${ANN_DIR}/AHR.cds.exons.bed" \
        -f PASS,. \
        -Oz \
        -o "${OUT_DIR}/${sample}.AHR.vcf.gz" \
        "${VCF_DIR}/${chr7_vcf}" \
        2>> "${LOG_DIR}/${sample}.AHR.bcftools.stderr.log"

    tabix -f -p vcf "${OUT_DIR}/${sample}.AHR.vcf.gz"

    bcftools view \
        -R "${ANN_DIR}/CYP1A1.cds.exons.bed" \
        -f PASS,. \
        -Oz \
        -o "${OUT_DIR}/${sample}.CYP1A1.vcf.gz" \
        "${VCF_DIR}/${chr15_vcf}" \
        2>> "${LOG_DIR}/${sample}.CYP1A1.bcftools.stderr.log"

    tabix -f -p vcf "${OUT_DIR}/${sample}.CYP1A1.vcf.gz"

done < "${SAMPLES}"

echo "[DONE] gene-specific VCFs written to ${OUT_DIR}"
