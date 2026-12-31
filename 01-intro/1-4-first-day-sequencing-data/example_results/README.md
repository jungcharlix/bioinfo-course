# 1-4 跑出來的結果

照這一課做一次，應該會得到跟這裡一樣的數字。

| 檔案 | 裡面是什麼 |
|---|---|
| `terminal_output.txt` | 看 FASTQ、BAM 和檢查碼：每一行指令，和印出來的字 |
| `r_output.txt` | 看最後那張表：每一行程式，和印出來的字 |
| `table1_samples.csv` | 八個樣本：誰的細胞、有沒有加藥、一共數到幾對 |
| `table2_genes.csv` | SRM、INS、FKBP5 三個基因：count 是表上的數字，cpm 是每一百萬對裡有幾對 |
| `table3_quality.csv` | 440 筆讀序，每個位置的平均分數 |
| `fig1_quality.png` | 每個位置的平均分數 |
| `fig2_totals.png` | 每個樣本的總數 |
| `fig3_FKBP5.png` | FKBP5，四個人加藥前後 |

三張表和三張圖是 `plot_results.R` 做出來的。圖上的字用英文，因為有些電腦的 R 畫不出中文字。
