# 練習資料從哪裡來

練習資料都是公開的研究資料，不是這個課程自己做的實驗。用在你的作業或論文時，請引用原本的論文。

## airway（1-2、1-4、1-5）

四個人的氣管平滑肌細胞，比較有沒有加類固醇 dexamethasone。

- **論文：** Himes BE 等人，2014，RNA-Seq transcriptome profiling identifies CRISPLD2 as a glucocorticoid responsive gene that modulates cytokine function in airway smooth muscle cells，PLoS ONE 9:e99625，[doi 10.1371/journal.pone.0099625](https://doi.org/10.1371/journal.pone.0099625)
- **原始資料：** GEO，編號 GSE52778
- **從哪裡拿的：** Bioconductor 的 [airway 套件](https://bioconductor.org/packages/airway)，作者 Michael Love
- **授權：** 套件標示 LGPL，可以再分享。條文放在 [LGPL-3.0.txt](licenses/LGPL-3.0.txt) 和 [GPL-3.0.txt](licenses/GPL-3.0.txt)。GEO 所屬的 NCBI [說明](https://ncbi.nlm.nih.gov/home/about/policies)，他們對資料的使用和散布不加限制，但是提供資料的人可能另有權利。

| 檔案 | 和套件裡的差別 |
|---|---|
| `airway_counts.csv` | 套件裡的計數表，另存成 csv |
| `airway_samples.csv` | 套件裡的樣本資料，另存成 csv，只留三欄 |
| `SRR1039508_subset.bam` 和 `.bai` | 套件附的一小段 BAM，`.bai` 是它的目錄 |
| `SRR1039508_demo_R1.fastq.gz` 和 `R2` | 從上面的 BAM 轉回來的，不是完整的原始檔 |
| `Homo_sapiens.GRCh37.75_subset.gtf` | 套件附的一小段註解，來自 Ensembl 第 75 版。Ensembl [說明](https://mart.ensembl.org/info/about/legal/disclaimer.html)，他們對資料的使用不加限制 |

這些檔案維持套件原本的授權，不是 MIT，也不是 CC BY-NC。

## 胰島素的序列（1-2 第三題）

UniProt，編號 P01308，授權 [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/)。

以上授權在 2026 年 12 月 31 日查過。
