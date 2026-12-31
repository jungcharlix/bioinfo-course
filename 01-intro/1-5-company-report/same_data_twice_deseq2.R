# 同一份資料算兩次：有沒有告訴 DESeq2 哪兩個樣本是同一個人
# 先把工作目錄設到放這個檔的資料夾：setwd("你放這個資料夾的位置")
# 要先裝 DESeq2（只需要做一次）：
#   install.packages("BiocManager"); BiocManager::install("DESeq2")
suppressPackageStartupMessages(library(DESeq2))
x <- read.csv("airway_counts.csv"); m <- as.matrix(x[, -(1:2)]); rownames(m) <- x$gene_id
s <- read.csv("airway_samples.csv"); s$dex <- factor(s$dex, levels = c("untrt", "trt")); s$cell <- factor(s$cell)
m <- m[rowSums(m >= 10) >= 3, ]                       # 太少的基因先拿掉

run <- function(design) {
  dds <- DESeq(DESeqDataSetFromMatrix(m, s, design), quiet = TRUE)
  as.data.frame(results(dds, alpha = 0.05))
}
a <- run(~ dex)                                       # 沒說誰跟誰是同一個人
b <- run(~ cell + dex)                                # cell 是誰的細胞，說清楚
n <- function(r) sum(r$padj < 0.05, na.rm = TRUE)
cat("沒說清楚：", n(a), "個；說清楚：", n(b), "個；差", n(b) - n(a), "個\n")

# CRISPLD2 在說清楚的那份名單裡排第幾（照 p 值由小到大）
o <- b[order(b$pvalue), ]; name <- x$gene_name[match(rownames(o), x$gene_id)]
cat("CRISPLD2 排第", which(name == "CRISPLD2"), "\n"); print(head(name, 10))

# 倍數：說清楚的那份名單裡，差到兩倍以上的，和不到 1.5 倍的
h <- b[which(b$padj < 0.05), ]
cat("兩倍以上", sum(abs(h$log2FoldChange) >= 1), "個；不到 1.5 倍", sum(abs(h$log2FoldChange) < log2(1.5)), "個\n")

# 名字寫反：把第一個人的兩支管子對調，再算一次
s_bad <- s; s_bad$dex[1:2] <- s$dex[2:1]
r <- as.data.frame(results(DESeq(DESeqDataSetFromMatrix(m, s_bad, ~ cell + dex), quiet = TRUE), alpha = 0.05))
cat("第一個人的兩支寫反之後，剩下", n(r), "個\n")

# XIST：女生的細胞很多，男生的幾乎沒有。同一個人的兩支應該要像
x[x$gene_name == "XIST", ]
