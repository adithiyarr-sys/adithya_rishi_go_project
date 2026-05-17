library(clusterProfiler)
library(org.Hs.eg.db)
library(enrichplot)

adithya_genes <- readLines("adithya_rishi_gene_list.txt")

go_results <- enrichGO(gene          = adithya_genes,
                       keyType       = "SYMBOL",
                       OrgDb         = org.Hs.eg.db,
                       ont           = "BP",       
                       pAdjustMethod = "BH",       
                       pvalueCutoff  = 0.05,       
                       qvalueCutoff  = 0.05)

write.csv(as.data.frame(go_results), file="adithya_rishi_GO_results.csv", row.names=FALSE)

pdf("adithya_rishi_nrf1_dotplot.pdf", width=12, height=8)
dotplot(go_results, showCategory=20, title="GO Biological Processes: Adithya Rishi NRF1 Targets")
dev.off()

