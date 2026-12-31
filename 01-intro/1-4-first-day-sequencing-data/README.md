# 1-4 拿到定序資料的第一天：FASTQ、BAM、count matrix 是什麼？

影片：影片準備中

定序公司寄來一堆檔案，打開像亂碼，第一天要先看什麼？這一課跟著一筆真的讀序走一趟，從 FASTQ、BAM，走到最後那張數好的表。

## 這裡有什麼

| 檔案 | 裡面是什麼 |
|---|---|
| `count_reads.R` | 第一部分：打開數好的表，算出影片裡的數字。不用安裝套件 |
| `first_day_commands.sh` | 第二部分：看 FASTQ 和 BAM、算檢查碼。需要 samtools |
| `plot_results.R` | 想畫圖再用：做出三張表和三張圖。不用安裝套件 |
| `data/` | 練習資料：數好的表、兩個 FASTQ、一個 BAM 和它的目錄（bai）、一個註解檔（gtf） |
| [example_results/](example_results/) | 跑出來的結果，可以拿來對 |
| [handouts/1-4-tutorial.pdf](handouts/1-4-tutorial.pdf) | 操作教學，5 頁，給第一次開程式的人 |
| [handouts/1-4-handout.pdf](handouts/1-4-handout.pdf) | 重點講義，2 頁 |
| [handouts/1-4-transcript.pdf](handouts/1-4-transcript.pdf) | 影片台詞，左邊有影片時間 |
| [handouts/1-4-references.pdf](handouts/1-4-references.pdf) | 文獻清單，照影片時間排 |

**操作教學裡的檔名和這裡不一樣。** 內容相同，只是這裡改成英文檔名，比較不會在電腦上出錯：

| 操作教學裡寫的 | 這裡的檔名 |
|---|---|
| 1-4_程式和練習檔.zip | 1-4-first-day-sequencing-data.zip |
| 數讀序_程式碼.R | count_reads.R |
| 定序資料的第一天_指令.sh | first_day_commands.sh |
| 練習檔（資料夾） | data（資料夾） |
| 1-4_跑出來的結果.zip | example_results（資料夾） |
| 1-4_畫結果圖.R | plot_results.R |

## 怎麼跑

**第一部分：R（建議先做）**

1. 用 RStudio 打開 `count_reads.R`。
2. 選單按 Session → Set Working Directory → Choose Directory，選 `data` 資料夾。
3. 從第一行開始，一行一行按 Ctrl + Enter（Mac 是 Command + Enter）。

程式最後一段是進階，會從 BAM 自己數一次，要先裝 Rsubread。沒有裝也沒關係，程式會自己跳過。

**第二部分：終端機**

1. 打開終端機，用 `cd` 走到 `data` 資料夾。Windows 要先裝 WSL，在 WSL 裡做。
2. 用記事本打開 `first_day_commands.sh`，一行一行複製到終端機。

在 Mac 上，`zcat` 要改成 `gzcat`，`md5sum` 要改成 `md5`。

## 跑出來應該長這樣

| 看什麼 | 結果 |
|---|---|
| 表的大小 | 63677 列、8 欄 |
| SRM 的第一格 | 1004 |
| INS（胰島素） | 八個樣本都是 0 |
| FKBP5，前兩個樣本 | 260 和 4652 |
| FKBP5，每一百萬對裡有幾對 | 12.6 和 247.3，大約差 19.6 倍 |
| R1 和 R2 的行數 | 都是 1760，也就是 440 筆讀序 |
| `1:11114000-11116000` 這一段的讀序 | 989 |
| R1 的檢查碼 | `0cdd39ded7904be798d0a6d9218c120f` |

完整的輸出在 [example_results/](example_results/)。

## 在哪裡試過

Linux，R 4.5.3、samtools 1.25、Rsubread 2.24.0。Mac 和 Windows 還沒有實際試過。

## 資料從哪裡來

airway 研究（GEO：GSE52778），取自 Bioconductor 的 airway 套件。論文：Himes 等人 2014，PLoS ONE，[doi 10.1371/journal.pone.0099625](https://doi.org/10.1371/journal.pone.0099625)。

- `airway_counts.csv` 是完整的表。
- BAM 和 gtf 只有第一號染色體的一小段，用的是 GRCh37。
- FASTQ 是從這個 BAM 轉回來的，不是完整的原始檔。

授權看 [DATA-SOURCES.md](../../DATA-SOURCES.md)。

[回到主題 1](../README.md)
