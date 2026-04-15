#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
export PROJECT_DIR

META_DIR="${PROJECT_DIR}/metadata"
OUT_DIR="${PROJECT_DIR}/results/annotations"

mkdir -p "${OUT_DIR}"

python3 - <<'PY'
import csv
import os

project_dir = os.environ["PROJECT_DIR"]
meta_dir = os.path.join(project_dir, "metadata")
out_dir = os.path.join(project_dir, "results", "annotations")

genes = [
    ("AHR", os.path.join(meta_dir, "AHR.refGene.tsv")),
    ("CYP1A1", os.path.join(meta_dir, "CYP1A1.refGene.tsv")),
]

for gene, path in genes:
    with open(path) as f:
        reader = csv.DictReader(f, delimiter="\t")
        row = next(reader)

    transcript = row["#name"]
    chrom = row["chrom"].removeprefix("chr")
    strand = row["strand"]
    cds_start = int(row["cdsStart"])
    cds_end = int(row["cdsEnd"])

    exon_starts = [int(x) for x in row["exonStarts"].strip(",").split(",") if x]
    exon_ends   = [int(x) for x in row["exonEnds"].strip(",").split(",") if x]

    clipped = []
    for s, e in zip(exon_starts, exon_ends):
        cs = max(s, cds_start)
        ce = min(e, cds_end)
        if cs < ce:
            clipped.append((chrom, cs, ce, gene, "0", strand))

    clipped.sort(key=lambda x: x[1])

    bed_path = os.path.join(out_dir, f"{gene}.cds.exons.bed")
    with open(bed_path, "w") as out:
        for i, (c, s, e, g, score, st) in enumerate(clipped, start=1):
            out.write(f"{c}\t{s}\t{e}\t{g}_CDS_exon{i}\t{score}\t{st}\n")

    meta_path = os.path.join(out_dir, f"{gene}.meta.tsv")
    with open(meta_path, "w") as out:
        out.write("gene\ttranscript\tchrom\tstrand\tcdsStart\tcdsEnd\texonCount\n")
        out.write(f"{gene}\t{transcript}\t{chrom}\t{strand}\t{cds_start}\t{cds_end}\t{len(clipped)}\n")

    total_len = sum(e - s for _, s, e, _, _, _ in clipped)
    print(f"[OK] {gene}: transcript={transcript}, chrom={chrom}, strand={strand}, CDS_exons={len(clipped)}, CDS_len={total_len}")
PY
