#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PROT_DIR="${PROJECT_DIR}/results/proteins"
OUT_DIR="${PROJECT_DIR}/results/final_plot_alignments"

mkdir -p "${OUT_DIR}"

command -v clustalo >/dev/null 2>&1 || { echo "ERROR: clustalo not found"; exit 1; }

# -------------------------
# AHR final display set
# keep:
# - reference
# - hap1 only for archaic samples
# - BOTH alleles for UstIshim
# -------------------------
cat \
  "${PROT_DIR}/AHR.NM_001621.GRCh37.cds.pep.fa" \
  "${PROT_DIR}/Altai.AHR.hap1.cds.pep.fa" \
  "${PROT_DIR}/Vindija33.19.AHR.hap1.cds.pep.fa" \
  "${PROT_DIR}/Chagyrskaya8.AHR.hap1.cds.pep.fa" \
  "${PROT_DIR}/Denisova3.AHR.hap1.cds.pep.fa" \
  "${PROT_DIR}/Denisova25.AHR.hap1.cds.pep.fa" \
  "${PROT_DIR}/UstIshim.AHR.hap1.cds.pep.fa" \
  "${PROT_DIR}/UstIshim.AHR.hap2.cds.pep.fa" \
  > "${OUT_DIR}/AHR.final_plot.pep.fa"

clustalo \
  -i "${OUT_DIR}/AHR.final_plot.pep.fa" \
  -o "${OUT_DIR}/AHR.final_plot.aln.fa" \
  --outfmt=fasta \
  --force

# -------------------------
# CYP1A1 final display set
# keep one representative sequence per sample (hap1)
# -------------------------
cat \
  "${PROT_DIR}/CYP1A1.NM_001319217.GRCh37.cds.pep.fa" \
  "${PROT_DIR}/Altai.CYP1A1.hap1.cds.pep.fa" \
  "${PROT_DIR}/Vindija33.19.CYP1A1.hap1.cds.pep.fa" \
  "${PROT_DIR}/Chagyrskaya8.CYP1A1.hap1.cds.pep.fa" \
  "${PROT_DIR}/Denisova3.CYP1A1.hap1.cds.pep.fa" \
  "${PROT_DIR}/Denisova25.CYP1A1.hap1.cds.pep.fa" \
  "${PROT_DIR}/UstIshim.CYP1A1.hap1.cds.pep.fa" \
  > "${OUT_DIR}/CYP1A1.final_plot.pep.fa"

clustalo \
  -i "${OUT_DIR}/CYP1A1.final_plot.pep.fa" \
  -o "${OUT_DIR}/CYP1A1.final_plot.aln.fa" \
  --outfmt=fasta \
  --force

echo "[DONE] final plot-ready FASTA/alignment files written to:"
echo "       ${OUT_DIR}"
