#!/bin/bash

# 1. Format annotation file and extract Transcription Start Sites
zcat data/human_gene_annotation.tsv.gz | awk 'BEGIN{FS="\t"; OFS="\t"} NR>1 {
    chrom_raw = $5;
    if (chrom_raw == "MT") { chrom = "chrM"; } else { chrom = "chr" chrom_raw; }
    if (chrom ~ /^chr([1-9]|1[0-9]|2[0-2]|[XYM])$/) {
        strand = ($6 == "1") ? "+" : "-";
        print chrom, $8, $8+1, chrom"@"$8"-"$8+1"|adithya_rishi_"$7, ".", strand
    }
}' > tss.bed

# 2. Expand upstream to capture promoter regions
bedtools slop -i tss.bed -g hg38.chrom.sizes -s -l 500 -r 0 > promoters_500bp.bed

# 3. Extract actual DNA sequences
bedtools getfasta -fi hg38.fa -bed promoters_500bp.bed -fo adithya_rishi_promoter_sequences.fa -name

# 4. Search for the NRF1 Motif and extract candidate genes
grep -i -B 1 "GCGC..GCGC" adithya_rishi_promoter_sequences.fa | grep "^>" > adithya_rishi_matched_headers.txt
cat adithya_rishi_matched_headers.txt | awk -F"|adithya_rishi_" '{print $2}' | sed 's/::.*//' | sort -u > adithya_rishi_gene_list.txt
