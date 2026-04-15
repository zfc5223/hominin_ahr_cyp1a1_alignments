# Hominin AHR/CYP1A1 protein alignments
This analysis extends the findings of Hubbard et al. (2016) by incorporating additional high-coverage Neanderthal and Denisovan genomes.
This repository contains the upstream analysis workflow used to reconstruct coding sequences (CDS) and protein sequences for **AHR** and **CYP1A1** from high-coverage ancient hominin VCF files, and to generate alignment files used for downstream figure preparation.

## description

The workflow was designed to:

1. extract **AHR** and **CYP1A1** coding-region variants from chromosome-level ancient hominin VCFs,
2. reconstruct CDS sequences,
3. translate CDS into protein sequences,
4. align protein sequences across samples,
5. generate a manuscript-specific subset of alignment files for final plotting.

## Samples included

Ancient hominin genomes used in this analysis were obtained from previously published high-coverage datasets, including Altai Neanderthal (Prüfer et al. 2014), Vindija 33.19 (Prüfer et al. 2017), Chagyrskaya 8 (Mafessoni et al. 2020), Denisova 3 (Meyer et al. 2012), Denisova 25 (bioRxiv preprint), and the early modern human Ust’-Ishim (Fu et al. 2014).




## Repository structure
```text
metadata/                gene models and sample sheet
scripts/                 stepwise analysis scripts
VCFs/                    downloaded chromosome-level VCFs
results/
  annotations/           CDS exon BED files and transcript metadata
  gene_vcfs/             gene-specific VCF subsets
  cds/                   reconstructed CDS fasta files
  proteins/              translated protein fasta files
  alignments/            full protein alignments
  comparisons/           allele protein identity summaries
  final_plot_alignments/ manuscript-specific plot input alignments
```

## Input files
### 1. Gene annotation files

Gene annotation tables for AHR and CYP1A1 were obtained from the UCSC Genome Browser using the Table Browser tool.

Assembly: Feb. 2009 (GRCh37/hg19)

Group: Genes and Gene Predictions

Track: NCBI Refseq

Table: UCSC RefSeq(refGene)

### Selected transcripts

For each gene, a single representative transcript was selected:

CYP1A1: NM_001319217 ```metadata/CYP1A1.refGene.tsv```

AHR: NM_001621 ```metadata/AHR.refGene.tsv```


### 2. Sample sheet
```metadata/samples.tsv``` contains:

sample name

chromosome 7 VCF filename

chromosome 15 VCF filename
### 3. Reference genome
The workflow requires the ```GRCh37/human_g1k_v37``` reference FASTA and .fai index.

Because the reference FASTA is not distributed in this repository, its path must be configured locally before running ```04_reconstruct_cds.sh.```


## requirements
```text
bash
wget
htslib (bgzip, tabix)
bcftools
samtools
python3
EMBOSS (transeq)
Clustal Omega (clustalo)
gzip / gunzip
```



### Step 0. Download chromosome-level VCFs
Downloads chromosome 7 and chromosome 15 VCFs for all samples.
```bash
bash scripts/00_VCF_download.sh
```
### Step 1. Re-compress and re-index Chagyrskaya8 VCFs for bcftools compatibility

The original Chagyrskaya8 VCF files were not distributed in a bgzip-compatible format. This step ensures that the Chagyrskaya8 VCF files conform to the compression and indexing requirements expected by `bcftools` and downstream extraction steps.

```bash
bash scripts/01_fix_chagyrskaya8_bgzip.sh
```
### Step 2. Build CDS exon models

Extracts the coding sequence (CDS) boundaries for annotation tables for **AHR** and **CYP1A1**, intersects CDS coordinates with exon coordinates, and outputs CDS-only exon models in BED format.

```bash
bash scripts/02_build_gene_models.sh
```
For each gene, the script generates:

`results/annotations/AHR.cds.exons.bed`

`results/annotations/CYP1A1.cds.exons.bed`

gene metadata tables

### Step 3. Extract gene-specific VCFs
`scripts/03_extract_gene_vcfs.sh` extracts CDS-region variants for AHR and CYP1A1 from chromosome-level VCF files for each sample.
The script uses CDS exon BED files generated in `Step 02` and applies `bcftools view -R` to retain only variants overlapping the curated coding exons of each target gene.

```bash
bash scripts/03_extract_gene_vcfs.sh
```
### Step 4. Reconstruct allele-specific CDS sequences
`scripts/04_build_cds_fastas.sh` reconstructs coding sequences (CDS) for AHR and CYP1A1 from the reference genome and gene-specific VCF files.

For each gene, CDS exon sequences are extracted from the reference genome and concatenated to generate the full reference CDS. For genes located on the negative strand, sequences are reverse-complemented to obtain the correct transcript orientation.

For each sample, variants from gene-specific VCF files are applied using bcftools consensus. Two CDS sequences per sample are generated using the -H 1 and -H 2 options.

These sequences represent two allele-specific CDS sequences derived from diploid genotypes

Input reference genome FASTA provided via environment variable:
```bash
export REF_FASTA=/path/to/reference.fa
```
```bash
bash scripts/04_reconstruct_cds.sh
```
### Step 5. Translate allele-specific CDS sequences and generate protein alignments
Translates CDS fasta files to protein sequences using `transeq`
concatenates all protein sequences by gene
aligns proteins with `clustalo`

```bash
bash scripts/05_translate_and_align.sh
```

Outputs are written to:

`results/proteins/`

`results/alignments/`

### Step 6. Sanity check outputs
```bash
bash scripts/06_sanity_check_outputs.sh
```
Reports file counts, sequence counts, lengths, and alignment headers.
### Step 7. compares allele-specific protein sequences for each sample and gene.

For each sample and gene:

hap1 and hap2 protein sequences are extracted
sequence lengths are computed
sequences are compared for identity

```bash
bash scripts/07_check_allele_protein_consistency.sh
```

Outputs:

`results/comparisons/allele_protein_identity.tsv`

`results/comparisons/allele_representative_choice.tsv`
### Step 8. Build specific final plot alignments
```bash
bash scripts/08_build_final_plot_alignments.sh
```
Creates a reduced alignment set for downstream figure preparation.

Current selection logic:

AHR: GRCh37 reference, archaic hap1 sequences, and both Ust'-Ishim alleles
CYP1A1: GRCh37 reference and one representative sequence per sample (currently hap1)

Outputs:

`results/final_plot_alignments/AHR.final_plot.pep.fa`

`results/final_plot_alignments/AHR.final_plot.aln.fa`

`results/final_plot_alignments/CYP1A1.final_plot.pep.fa`

`results/final_plot_alignments/CYP1A1.final_plot.aln.fa`
## Citation

- Hubbard TD, Murray IA, Bisson WH, et al. (2016). Divergent Ah receptor ligand selectivity during hominin evolution. *Molecular Biology and Evolution* 33:2648–2658.
  
- Meyer M, Kircher M, Gansauge MT, et al. (2012). A high-coverage genome sequence from an archaic Denisovan individual. *Science* 338:222–226. 

- Prüfer K, Racimo F, Patterson N, et al. (2014). The complete genome sequence of a Neanderthal from the Altai Mountains. *Nature* 505:43–49.
  
- Fu Q, Li H, Moorjani P, et al. (2014). Genome sequence of a 45,000-year-old modern human from western Siberia. *Nature* 514:445–449. 

- Prüfer K, de Filippo C, Grote S, et al. (2017). A high-coverage Neandertal genome from Vindija Cave in Croatia. *Science* 358:655–658. 

- Mafessoni F, Grote S, de Filippo C, et al. (2020). A high-coverage Neandertal genome from Chagyrskaya Cave. *PNAS* 117:15132–15136.

- (Denisova 25) bioRxiv preprint (to be updated upon publication)


