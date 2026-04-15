#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PROT_DIR="${PROJECT_DIR}/results/proteins"
OUT_DIR="${PROJECT_DIR}/results/comparisons"

mkdir -p "${OUT_DIR}"

OUT1="${OUT_DIR}/allele_protein_identity.tsv"
OUT2="${OUT_DIR}/allele_representative_choice.tsv"

echo -e "sample\tgene\thap1_len\thap2_len\tidentical" > "${OUT1}"
echo -e "sample\tgene\trepresentative" > "${OUT2}"

samples=(
  "Altai"
  "Vindija33.19"
  "Chagyrskaya8"
  "Denisova3"
  "Denisova25"
  "UstIshim"
)

genes=(
  "AHR"
  "CYP1A1"
)

for sample in "${samples[@]}"
do
  for gene in "${genes[@]}"
  do
    f1="${PROT_DIR}/${sample}.${gene}.hap1.cds.pep.fa"
    f2="${PROT_DIR}/${sample}.${gene}.hap2.cds.pep.fa"

    [[ -f "${f1}" ]] || { echo "ERROR: missing ${f1}" >&2; exit 1; }
    [[ -f "${f2}" ]] || { echo "ERROR: missing ${f2}" >&2; exit 1; }

    seq1=$(grep -v '^>' "${f1}" | tr -d '\n')
    seq2=$(grep -v '^>' "${f2}" | tr -d '\n')

    len1=${#seq1}
    len2=${#seq2}

    if [[ "${seq1}" == "${seq2}" ]]; then
      identical="YES"
      representative="hap1"
    else
      identical="NO"
      representative="BOTH"
    fi

    echo -e "${sample}\t${gene}\t${len1}\t${len2}\t${identical}" >> "${OUT1}"
    echo -e "${sample}\t${gene}\t${representative}" >> "${OUT2}"
  done
done

echo "[DONE] wrote:"
echo "  ${OUT1}"
echo "  ${OUT2}"
