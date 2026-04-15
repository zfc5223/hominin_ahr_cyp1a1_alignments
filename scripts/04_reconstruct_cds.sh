#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
REF="${REF_FASTA:-}"

SAMPLES="${PROJECT_DIR}/metadata/samples.tsv"
ANN_DIR="${PROJECT_DIR}/results/annotations"
GVCF_DIR="${PROJECT_DIR}/results/gene_vcfs"

REF_OUT_DIR="${PROJECT_DIR}/results/cds/reference"
HAP_OUT_DIR="${PROJECT_DIR}/results/cds/haplotypes"
TMP_DIR="${PROJECT_DIR}/results/tmp_cds"

mkdir -p "${REF_OUT_DIR}" "${HAP_OUT_DIR}" "${TMP_DIR}"

command -v samtools >/dev/null 2>&1 || { echo "ERROR: samtools not found"; exit 1; }
command -v bcftools >/dev/null 2>&1 || { echo "ERROR: bcftools not found"; exit 1; }
command -v python3 >/dev/null 2>&1 || { echo "ERROR: python3 not found"; exit 1; }

[[ -f "${REF}" ]] || { echo "ERROR: reference fasta not found: ${REF}"; exit 1; }
[[ -f "${REF}.fai" ]] || { echo "ERROR: reference fasta index not found: ${REF}.fai"; exit 1; }

build_reference_cds() {
    local gene="$1"
    local bed="${ANN_DIR}/${gene}.cds.exons.bed"
    local meta="${ANN_DIR}/${gene}.meta.tsv"

    local transcript strand
    transcript=$(awk 'NR==2{print $2}' "${meta}")
    strand=$(awk 'NR==2{print $4}' "${meta}")

    local rawseq="${TMP_DIR}/${gene}.reference.raw.txt"
    : > "${rawseq}"

    while read -r c start end exon_name score st
    do
        local region="${c}:$((start+1))-${end}"
        samtools faidx "${REF}" "${region}" \
            | grep -v '^>' \
            | tr -d '\n' >> "${rawseq}"
    done < "${bed}"

    python3 - <<PY
from pathlib import Path

raw = Path("${rawseq}").read_text().strip().upper()
strand = "${strand}"
gene = "${gene}"
transcript = "${transcript}"
outfile = Path("${REF_OUT_DIR}/${gene}.${transcript}.GRCh37.cds.fa")

def revcomp(seq):
    tab = str.maketrans("ACGTN", "TGCAN")
    return seq.translate(tab)[::-1]

seq = revcomp(raw) if strand == "-" else raw

with open(outfile, "w") as out:
    out.write(f">{gene}|{transcript}|GRCh37_reference_CDS\n")
    for i in range(0, len(seq), 60):
        out.write(seq[i:i+60] + "\n")
PY

    echo "[OK] reference CDS built for ${gene}"
}

build_sample_cds() {
    local sample="$1"
    local gene="$2"
    local hap="$3"

    local bed="${ANN_DIR}/${gene}.cds.exons.bed"
    local meta="${ANN_DIR}/${gene}.meta.tsv"
    local gvcf="${GVCF_DIR}/${sample}.${gene}.vcf.gz"

    local transcript strand
    transcript=$(awk 'NR==2{print $2}' "${meta}")
    strand=$(awk 'NR==2{print $4}' "${meta}")

    local rawseq="${TMP_DIR}/${sample}.${gene}.hap${hap}.raw.txt"
    : > "${rawseq}"

    local idx=0
    while read -r c start end exon_name score st
    do
        idx=$((idx+1))
        local region="${c}:$((start+1))-${end}"
        local exonfa="${TMP_DIR}/${sample}.${gene}.hap${hap}.exon${idx}.fa"

        samtools faidx "${REF}" "${region}" \
            | bcftools consensus -H "${hap}" "${gvcf}" > "${exonfa}" 2>/dev/null

        grep -v '^>' "${exonfa}" | tr -d '\n' >> "${rawseq}"
    done < "${bed}"

    python3 - <<PY
from pathlib import Path

raw = Path("${rawseq}").read_text().strip().upper()
strand = "${strand}"
sample = "${sample}"
gene = "${gene}"
transcript = "${transcript}"
hap = "${hap}"
outfile = Path("${HAP_OUT_DIR}/${sample}.${gene}.hap${hap}.cds.fa")

def revcomp(seq):
    tab = str.maketrans("ACGTN", "TGCAN")
    return seq.translate(tab)[::-1]

seq = revcomp(raw) if strand == "-" else raw

with open(outfile, "w") as out:
    out.write(f">{sample}|{gene}|{transcript}|hap{hap}|CDS\n")
    for i in range(0, len(seq), 60):
        out.write(seq[i:i+60] + "\n")
PY

    echo "[OK] ${sample} ${gene} hap${hap}"
}

build_reference_cds "AHR"
build_reference_cds "CYP1A1"

while read -r sample chr7_vcf chr15_vcf
do
    [[ "${sample}" == "sample" ]] && continue
    [[ -z "${sample}" ]] && continue

    build_sample_cds "${sample}" "AHR" 1
    build_sample_cds "${sample}" "AHR" 2
    build_sample_cds "${sample}" "CYP1A1" 1
    build_sample_cds "${sample}" "CYP1A1" 2

done < "${SAMPLES}"

echo "[DONE] CDS FASTA files written to:"
echo "       ${REF_OUT_DIR}"
echo "       ${HAP_OUT_DIR}"
