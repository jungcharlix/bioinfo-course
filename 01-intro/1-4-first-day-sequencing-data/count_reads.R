# 拿到定序資料的第一天：從最後那張表看起
# 先把工作目錄設到 data 資料夾：setwd("你放 data 資料夾的位置")

# ── 1. 打開數好的表（只用 R 本來就有的功能，不用安裝套件）
x <- read.csv("airway_counts.csv")
counts <- as.matrix(x[, -(1:2)])                 # 前兩欄是基因編號和名字，後面八欄是樣本
rownames(counts) <- x$gene_id
dim(counts)                                      # 63677 個基因，8 個樣本
head(counts[, 1:4])

# ── 2. 找幾個影片裡的基因
counts[x$gene_name == "SRM", ]                   # 第一個樣本是 1004
counts[x$gene_name == "INS", ]                   # 胰島素，八個樣本都是 0

# ── 3. 每個樣本一共讀到多少
colSums(counts)                                  # 最少 1,516 萬，最多 3,082 萬
sum(counts)                                      # 加起來大約 1 億 7,550 萬

# ── 4. 調整成一樣的基準：每一百萬筆裡有幾筆（FKBP5，前兩個樣本是同一個人）
fk <- counts[x$gene_name == "FKBP5", 1:2]
fk                                               # 還沒調整：260 和 4652
cpm <- fk / colSums(counts)[1:2] * 1e6
round(cpm, 1)                                    # 調整之後：12.6 和 247.3
unname(round(cpm[2] / cpm[1], 1))                # 大約差 19.6 倍

# ── 5. 進階，可以跳過：從 BAM 自己數一次
# 要先裝 Rsubread（只需要做一次）：
#   install.packages("BiocManager"); BiocManager::install("Rsubread")
if (requireNamespace("Rsubread", quietly = TRUE)) {
  fc <- Rsubread::featureCounts(
    "SRR1039508_subset.bam",
    annot.ext = "Homo_sapiens.GRCh37.75_subset.gtf",
    isGTFAnnotationFile = TRUE,
    isPairedEnd = TRUE                           # 雙端：兩頭算一次
  )
  print(fc$counts["ENSG00000116649", ])          # SRM，也是 1004
}
