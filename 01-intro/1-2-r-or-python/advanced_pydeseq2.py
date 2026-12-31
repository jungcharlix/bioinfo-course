# 進階：同一件事，Python 的 PyDESeq2
import os, pandas as pd, pydeseq2, warnings; warnings.filterwarnings("ignore")
from pydeseq2.dds import DeseqDataSet
from pydeseq2.ds import DeseqStats
if __name__ == "__main__":
    x = pd.read_csv("airway_counts.csv", index_col="gene_id").drop(columns="gene_name").T
    s = pd.read_csv("airway_samples.csv", index_col="sample")
    x = x.loc[:, (x >= 10).sum() >= 3]
    dds = DeseqDataSet(counts=x, metadata=s, design="~ cell + dex", quiet=True); dds.deseq2()
    st = DeseqStats(dds, contrast=["dex", "trt", "untrt"], alpha=0.05, quiet=True); st.summary()
    r = st.results_df; r.to_csv("deseq2_results_python.csv")
    print("PyDESeq2", pydeseq2.__version__, "  進來的基因", x.shape[1], "  padj < 0.05：", (r["padj"] < 0.05).sum())
    if os.path.exists("deseq2_results_r.csv"):      # 先跑過 advanced_deseq2.R，就順便比較兩邊
        a = pd.read_csv("deseq2_results_r.csv", index_col=0); A = set(a.index[a["padj"] < 0.05]); B = set(r.index[r["padj"] < 0.05])
        print("兩邊都有", len(A & B), " 只有 R", len(A - B), " 只有 Python", len(B - A), " log2FC 相關", round(a["log2FoldChange"].corr(r["log2FoldChange"]), 6))
