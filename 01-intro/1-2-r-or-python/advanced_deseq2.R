# 進階：找出所有有變化的基因，R 的 DESeq2
suppressPackageStartupMessages(library(DESeq2))
x <- read.csv("airway_counts.csv"); m <- as.matrix(x[, -(1:2)]); rownames(m) <- x$gene_id
s <- read.csv("airway_samples.csv"); s$dex <- factor(s$dex, levels = c("untrt", "trt")); s$cell <- factor(s$cell)
m <- m[rowSums(m >= 10) >= 3, ]
dds <- DESeq(DESeqDataSetFromMatrix(m, s, ~ cell + dex), quiet = TRUE)
r <- as.data.frame(results(dds, alpha = 0.05)); write.csv(r, "deseq2_results_r.csv")
cat("進來的基因", nrow(m), "  padj < 0.05：", sum(r$padj < 0.05, na.rm = TRUE), "\n")
