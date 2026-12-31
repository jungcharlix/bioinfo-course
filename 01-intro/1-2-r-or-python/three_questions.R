# 三題，用 R 各做一次（1-2 R 和 Python，要先學哪一個？）
# 需要的檔案：airway_counts.csv、airway_samples.csv（放在同一個資料夾）

# ── 第一題 DNA：哪一個字母不一樣（練習用的序列）──
a <- "GATTACACCTGAGCTTACGATCCGTAAGCT"
b <- "GATTACACCTGAGCTTGCGATCCGTAAGCT"
x <- strsplit(a, "")[[1]]          # 1. 拆成一個一個字母
y <- strsplit(b, "")[[1]]
which(x != y)                      # 2、3. 上下比，說出位置

# ── 第二題 RNA：CRISPLD2 加了藥有沒有變忙 ──
counts <- read.csv("airway_counts.csv")            # 1. 讀表格
samples <- read.csv("airway_samples.csv")
gene <- counts[counts$gene_name == "CRISPLD2", ]   # 2. 挑出這個基因
rowMeans(gene[, samples$sample[samples$dex == "untrt"]])   # 3. 算平均：沒加藥
rowMeans(gene[, samples$sample[samples$dex == "trt"]])     #    算平均：加了藥

# ── 第三題 蛋白質：胰島素哪一種零件最多（UniProt P01308）──
p <- paste0("MALWMRLLPLLALLALWGPDPAAAFVNQHLCGSHLVEALYLVCGERGFFYTPKTRREAEDL",
            "QVGQVELGGGPGAGSLQPLALEGSLQKRGIVEQCCTSICSLYQLENYCN")
z <- strsplit(p, "")[[1]]          # 拆開
sort(table(z), decreasing = TRUE)  # 數一數、排順序
length(z)
