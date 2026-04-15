#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

echo "=== annotation exon counts ==="
echo -n "AHR exons: "
wc -l < "${PROJECT_DIR}/results/annotations/AHR.cds.exons.bed"
echo -n "CYP1A1 exons: "
wc -l < "${PROJECT_DIR}/results/annotations/CYP1A1.cds.exons.bed"

echo
echo "=== gene VCF counts ==="
echo -n "AHR gene VCFs: "
ls "${PROJECT_DIR}"/results/gene_vcfs/*.AHR.vcf.gz | wc -l
echo -n "CYP1A1 gene VCFs: "
ls "${PROJECT_DIR}"/results/gene_vcfs/*.CYP1A1.vcf.gz | wc -l

echo
echo "=== CDS fasta counts ==="
echo -n "Reference CDS: "
ls "${PROJECT_DIR}"/results/cds/reference/*.fa | wc -l
echo -n "Haplotype CDS: "
ls "${PROJECT_DIR}"/results/cds/haplotypes/*.fa | wc -l

echo
echo "=== protein fasta counts ==="
echo -n "Protein FASTAs: "
ls "${PROJECT_DIR}"/results/proteins/*.pep.fa | wc -l

echo
echo "=== alignment sequence counts ==="
echo -n "AHR sequences: "
grep '^>' "${PROJECT_DIR}/results/alignments/AHR.all.pep.fa" | wc -l
echo -n "CYP1A1 sequences: "
grep '^>' "${PROJECT_DIR}/results/alignments/CYP1A1.all.pep.fa" | wc -l

echo
echo "=== reference CDS lengths ==="
echo -n "AHR CDS bp: "
grep -v '^>' "${PROJECT_DIR}/results/cds/reference/AHR.NM_001621.GRCh37.cds.fa" | tr -d '\n' | wc -c
echo -n "CYP1A1 CDS bp: "
grep -v '^>' "${PROJECT_DIR}/results/cds/reference/CYP1A1.NM_001319217.GRCh37.cds.fa" | tr -d '\n' | wc -c

echo
echo "=== reference protein lengths ==="
echo -n "AHR aa: "
grep -v '^>' "${PROJECT_DIR}/results/proteins/AHR.NM_001621.GRCh37.cds.pep.fa" | tr -d '\n' | wc -c
echo -n "CYP1A1 aa: "
grep -v '^>' "${PROJECT_DIR}/results/proteins/CYP1A1.NM_001319217.GRCh37.cds.pep.fa" | tr -d '\n' | wc -c

echo
echo "=== reference protein sequences ==="
cat "${PROJECT_DIR}/results/proteins/AHR.NM_001621.GRCh37.cds.pep.fa"
cat "${PROJECT_DIR}/results/proteins/CYP1A1.NM_001319217.GRCh37.cds.pep.fa"

echo
echo "=== alignment headers ==="
echo "--- AHR ---"
grep '^>' "${PROJECT_DIR}/results/alignments/AHR.all.pep.fa"
echo "--- CYP1A1 ---"
grep '^>' "${PROJECT_DIR}/results/alignments/CYP1A1.all.pep.fa"

echo
echo "[DONE] sanity check complete"
