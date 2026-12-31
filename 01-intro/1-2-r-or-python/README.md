# 1-2 R 和 Python，要先學哪一個？

影片：影片準備中

DNA、RNA、蛋白質各出一題，用 R 和 Python 各做一次，看看答案一不一樣。

## 這裡有什麼

| 檔案 | 裡面是什麼 |
|---|---|
| `three_questions.R` | 影片裡的三題，用 R 做。不用安裝任何套件 |
| `three_questions.py` | 同樣三題，用 Python 做。需要 pandas |
| `advanced_deseq2.R` | 進階：找出所有有變化的基因，用 R 的 DESeq2 |
| `advanced_pydeseq2.py` | 進階：同一件事，用 Python 的 PyDESeq2 |
| `airway_counts.csv` | 數好的表：63,677 個基因、8 個樣本 |
| `airway_samples.csv` | 樣本表：每個樣本是誰的細胞（cell）、有沒有加藥（dex） |

## 怎麼跑

**R（建議用 RStudio）**

1. 打開 `three_questions.R`。
2. 選單按 Session → Set Working Directory → To Source File Location，讓 R 知道檔案在哪裡。
3. 從第一行開始，一行一行按 Ctrl + Enter（Mac 是 Command + Enter）。

**Python**

1. 打開終端機，用 `cd` 走到這個資料夾。
2. 第一次要先裝 pandas，再執行程式：

```bash
pip install pandas
python three_questions.py
```

電腦說找不到 `python` 的話，把 `python` 換成 `python3` 再試一次。

**進階（可以跳過）**

R 要先裝 DESeq2，只需要做一次：

```r
install.packages("BiocManager")
BiocManager::install("DESeq2")
```

Python 要先裝 PyDESeq2，只需要做一次：

```bash
pip install pydeseq2
```

想比較兩邊，先跑 `advanced_deseq2.R`，再跑 `advanced_pydeseq2.py`。結果會存成 `deseq2_results_r.csv` 和 `deseq2_results_python.csv`。

## 跑出來應該長這樣

| 題目 | R | Python |
|---|---|---|
| 第一題 DNA：不一樣的字母在哪裡 | 17 | 16（Python 從 0 開始數，指的是同一個字母） |
| 第二題 RNA：CRISPLD2 的平均，沒加藥 | 888.5 | 888.5 |
| 第二題 RNA：CRISPLD2 的平均，加了藥 | 4842.75 | 4842.75 |
| 第三題 蛋白質：最多的零件，和總長度 | L 有 20 個，總共 110 個 | L 有 20 個，總共 110 個 |
| 進階：有變化的基因 | 4,099 個 | 3,917 個 |

進階那一題兩邊都有的是 3,865 個。套件版本不同，數字可能差一點。

第二題是還沒校正的簡單比法，用來練習讀表格。正式的分析請用進階那一題的工具。

## 在哪裡試過

Linux，R 4.5.3、DESeq2 1.50.2、Python 3.13、pandas 3.1.2、PyDESeq2 0.7.0。Mac、Windows 和上面的安裝指令還沒有實際試過。

## 資料從哪裡來

- `airway_counts.csv`、`airway_samples.csv`：airway 研究（GEO：GSE52778），取自 Bioconductor 的 airway 套件。四個人的氣管平滑肌細胞，比較有沒有加類固醇 dexamethasone。論文：Himes 等人 2014，PLoS ONE，[doi 10.1371/journal.pone.0099625](https://doi.org/10.1371/journal.pone.0099625)。
- 第三題的序列：UniProt P01308，人的胰島素剛做出來的樣子。
- 第一題的序列是自己編的練習，不是真的基因。

授權看 [DATA-SOURCES.md](../../DATA-SOURCES.md)。

[回到主題 1](../README.md)
