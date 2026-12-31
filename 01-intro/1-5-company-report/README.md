# 1-5 公司附了分析報告，還要自己分析嗎？

影片：影片準備中

同一份資料算兩次，只差有沒有告訴電腦「哪兩個樣本是同一個人」，找到的基因就差了一千多個。這一課的程式，把影片裡的數字重新算一次給你看。

## 這裡有什麼

| 檔案 | 裡面是什麼 |
|---|---|
| `same_data_twice_deseq2.R` | 同一份資料算兩次，也試試看把樣本名字寫反會怎樣。需要 DESeq2 |
| `airway_counts.csv` | 數好的表：63,677 個基因、8 個樣本 |
| `airway_samples.csv` | 樣本表：每個樣本是誰的細胞（cell）、有沒有加藥（dex） |

## 怎麼跑

第一次要先在 R 裡裝 DESeq2，只需要做一次：

```r
install.packages("BiocManager")
BiocManager::install("DESeq2")
```

1. 用 RStudio 打開 `same_data_twice_deseq2.R`。
2. 選單按 Session → Set Working Directory → To Source File Location，讓 R 知道檔案在哪裡。
3. 從第一行開始，一行一行按 Ctrl + Enter（Mac 是 Command + Enter）。

## 跑出來應該長這樣

| 算什麼 | 結果 |
|---|---|
| 沒說哪兩個樣本是同一個人 | 2,782 個有變化的基因 |
| 說清楚之後 | 4,099 個，多了 1,317 個 |
| CRISPLD2 照 p 值排第幾 | 第 57 |
| 差到兩倍以上的 | 1,000 個 |
| 不到 1.5 倍的 | 2,031 個 |
| 第一個人的兩支名字寫反之後 | 剩下 2 個 |
| XIST 在八個樣本讀到幾次 | 0、2、2、0、0、0、3929、3042 |

套件版本不同，數字可能差一點。

## 在哪裡試過

Linux，R 4.5.3、DESeq2 1.50.2。Mac、Windows 和上面的安裝指令還沒有實際試過。

## 資料從哪裡來

airway 研究（GEO：GSE52778），取自 Bioconductor 的 airway 套件。論文：Himes 等人 2014，PLoS ONE，[doi 10.1371/journal.pone.0099625](https://doi.org/10.1371/journal.pone.0099625)。

DESeq2：Love 等人 2014，Genome Biology，[doi 10.1186/s13059-014-0550-8](https://doi.org/10.1186/s13059-014-0550-8)。

授權看 [DATA-SOURCES.md](../../DATA-SOURCES.md)。

[回到主題 1](../README.md)
