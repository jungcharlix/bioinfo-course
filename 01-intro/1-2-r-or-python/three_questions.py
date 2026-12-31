# 三題，用 Python 各做一次（1-2 R 和 Python，要先學哪一個？）
# 需要的檔案：airway_counts.csv、airway_samples.csv（放在同一個資料夾）；需要 pandas
import pandas as pd
from collections import Counter

# ── 第一題 DNA：哪一個字母不一樣（練習用的序列）──
a = "GATTACACCTGAGCTTACGATCCGTAAGCT"
b = "GATTACACCTGAGCTTGCGATCCGTAAGCT"
for i in range(30):          # 1. 一個一個字母
    if a[i] != b[i]:         # 2. 上下比
        print(i)             # 3. 說出位置（Python 從 0 開始數）

# ── 第二題 RNA：CRISPLD2 加了藥有沒有變忙 ──
counts = pd.read_csv("airway_counts.csv")             # 1. 讀表格
samples = pd.read_csv("airway_samples.csv")
gene = counts[counts["gene_name"] == "CRISPLD2"]      # 2. 挑出這個基因
print(gene[samples["sample"][samples["dex"] == "untrt"]].mean(axis=1))   # 3. 算平均：沒加藥
print(gene[samples["sample"][samples["dex"] == "trt"]].mean(axis=1))     #    算平均：加了藥

# ── 第三題 蛋白質：胰島素哪一種零件最多（UniProt P01308）──
p = ("MALWMRLLPLLALLALWGPDPAAAFVNQHLCGSHLVEALYLVCGERGFFYTPKTRREAEDL"
     "QVGQVELGGGPGAGSLQPLALEGSLQKRGIVEQCCTSICSLYQLENYCN")
print(Counter(p).most_common())   # 數一數、排順序
print(len(p))
