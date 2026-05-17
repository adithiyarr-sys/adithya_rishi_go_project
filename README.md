# Gene Ontology (GO) Enrichment Pipeline

## Project Overview
This repository contains an automated computational biology pipeline designed to identify target genes for the **NRF1** transcription factor and perform a statistical Gene Ontology Enrichment Analysis.

## Methodology
The data extraction and formatting were executed via the Linux command line using `bedtools` and custom `awk`/`grep` stream processing. The statistical analysis was performed in R.
1. **Promoter Extraction:** Extracted 500bp upstream regions from human genome annotations.
2. **Motif Scanning:** Searched for the NRF1 binding motif (`GCGCNNGCGC`) to isolate a unique target gene list.
3. **GO Analysis:** Utilized Bioconductor's `clusterProfiler` to calculate significantly enriched Biological Processes (p < 0.05).

## Repository Contents
* `pipeline.sh`: Shell script detailing the genomic data extraction and motif scanning.
* `go_analysis.R`: R script for statistical enrichment and data visualization.
* `adithya_rishi_gene_list.txt`: The isolated target genes containing the NRF1 motif.
* `adithya_rishi_GO_results.csv`: Complete statistical pathways output.
* `adithya_rishi_nrf1_dotplot.pdf`: High-resolution visualization of the top biological processes.
