# 1-4 拿到定序資料的第一天：把結果存成表格，再畫三張圖
# 先把工作目錄設到 data 資料夾：setwd("你放 data 資料夾的位置")
# 只用 R 本來就有的功能，不用安裝套件。跑完，檔案會出現在 data 裡的 results 資料夾。
# 圖上的字用英文，因為有些電腦的 R 畫不出中文字。

dir.create("results", showWarnings = FALSE)

# ── 1. 讀表，加上樣本表（誰的細胞、有沒有加藥）
x <- read.csv("airway_counts.csv")
counts <- as.matrix(x[, -(1:2)])
rownames(counts) <- x$gene_id
total <- colSums(counts)
samples <- data.frame(
  sample = colnames(counts),
  person = rep(1:4, each = 2),
  drug   = rep(c("no", "yes"), 4),               # 每個人兩個樣本：沒加藥、加了藥
  total_pairs = total
)
write.csv(samples, "results/table1_samples.csv", row.names = FALSE)

# ── 2. 影片裡的三個基因：表上的數字，和每一百萬對裡有幾對（cpm）
genes <- c("SRM", "INS", "FKBP5")
raw <- counts[match(genes, x$gene_name), ]
cpm <- t(t(raw) / total * 1e6)
out <- data.frame(gene = rep(genes, 2), value = rep(c("count", "cpm"), each = 3),
                  rbind(raw, round(cpm, 1)), row.names = NULL)
write.csv(out, "results/table2_genes.csv", row.names = FALSE)

# ── 3. FASTQ 每個位置的平均分數（第 4 行的符號，減 33 就是分數）
fq <- readLines(gzfile("SRR1039508_demo_R1.fastq.gz"))
q <- sapply(fq[seq(4, length(fq), 4)], function(s) utf8ToInt(s) - 33, USE.NAMES = FALSE)
quality <- data.frame(position = 1:nrow(q), mean_score = round(rowMeans(q), 1))
write.csv(quality, "results/table3_quality.csv", row.names = FALSE)

# ── 4. 三張圖
pic <- function(file, draw) {
  png(file.path("results", file), width = 1600, height = 1000, res = 200)
  par(mar = c(6.2, 4.6, 2.6, 1)); draw(); invisible(dev.off())
}
two <- c(no = "#C9B77A", yes = "#B9530F")
pic("fig1_quality.png", function() {
  plot(quality, type = "h", lwd = 6, lend = 1, col = "#0F7A5F", ylim = c(0, 42),
       xlab = "Position in the read", ylab = "Mean quality score", main = "440 reads, R1")
})
pic("fig2_totals.png", function() {
  barplot(total / 1e6, ylim = c(0, 36), col = two[samples$drug], border = NA, las = 2, cex.names = .8,
          ylab = "Read pairs (million)", main = "Total counts per sample")
  legend("topright", c("no drug", "drug"), fill = two, border = NA, bty = "n", horiz = TRUE, cex = .8)
})
pic("fig3_FKBP5.png", function() {
  m <- matrix(cpm[3, ], nrow = 2)                # FKBP5 在第 3 列；一欄一個人
  b <- barplot(m, beside = TRUE, col = two, border = NA, names.arg = paste("Person", 1:4),
               ylim = c(0, max(m) * 1.2), ylab = "Counts per million", main = "FKBP5")
  text(b, m, sprintf("%.1f", m), pos = 3, cex = .8)
  legend("topright", c("no drug", "drug"), fill = two, border = NA, bty = "n", cex = .8)
})
list.files("results")
