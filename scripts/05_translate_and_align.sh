#!/usr/bin/env bash
set -euo pipefail
shopt -s nullglob

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

REF_CDS_DIR="${PROJECT_DIR}/results/cds/reference"
HAP_CDS_DIR="${PROJECT_DIR}/results/cds/haplotypes"
PEP_DIR="${PROJECT_DIR}/results/proteins"
ALN_DIR="${PROJECT_DIR}/results/alignments"

mkdir -p "${PEP_DIR}" "${ALN_DIR}"

command -v transeq >/dev/null 2>&1 || { echo "ERROR: transeq not found"; exit 1; }
command -v clustalo >/dev/null 2>&1 || { echo "ERROR: clustalo not found"; exit 1; }

cds_files=( "${REF_CDS_DIR}"/*.fa "${HAP_CDS_DIR}"/*.fa )

if [[ ${#cds_files[@]} -eq 0 ]]; then
    echo "ERROR: no CDS fasta files found in ${REF_CDS_DIR} or ${HAP_CDS_DIR}"
    exit 1
fi

for f in "${cds_files[@]}"
do
    base=$(basename "${f}" .fa)

    transeq \
        -sequence "${f}" \
        -outseq "${PEP_DIR}/${base}.pep.fa" \
        -frame 1 \
        -trim Y \
        -auto

    # overwrite FASTA header with informative file-based name
    sed -i "1s|^>.*$|>${base}|" "${PEP_DIR}/${base}.pep.fa"
done

ahr_files=( "${PEP_DIR}"/AHR.*.pep.fa "${PEP_DIR}"/*.AHR.hap*.pep.fa )
cyp_files=( "${PEP_DIR}"/CYP1A1.*.pep.fa "${PEP_DIR}"/*.CYP1A1.hap*.pep.fa )

cat "${ahr_files[@]}" > "${ALN_DIR}/AHR.all.pep.fa"
cat "${cyp_files[@]}" > "${ALN_DIR}/CYP1A1.all.pep.fa"

clustalo \
    -i "${ALN_DIR}/AHR.all.pep.fa" \
    -o "${ALN_DIR}/AHR.all.pep.aln.fa" \
    --outfmt=fasta \
    --force

clustalo \
    -i "${ALN_DIR}/CYP1A1.all.pep.fa" \
    -o "${ALN_DIR}/CYP1A1.all.pep.aln.fa" \
    --outfmt=fasta \
    --force

echo "[DONE] protein FASTAs and alignments written to:"
echo "       ${PEP_DIR}"
echo "       ${ALN_DIR}"
