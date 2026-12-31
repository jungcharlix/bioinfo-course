# 拿到定序資料的第一天 ── 影片裡的指令
# 一行一行複製到終端機執行（Mac 或 Linux；Windows 請先裝 WSL，在 WSL 裡跑）。
# 先切換到 data 資料夾：cd "你放 data 資料夾的位置"

# ── 0. 安裝 samtools（只需要做一次；要先裝好 conda）
#   conda create -n seq -c conda-forge -c bioconda samtools
#   conda activate seq

# ── 1. FASTQ：每一筆讀序四行（Mac 請把 zcat 改成 gzcat）
zcat SRR1039508_demo_R1.fastq.gz | head -n 4
zcat SRR1039508_demo_R1.fastq.gz | grep -A 3 SRR1039508.11414111      # 影片裡的那一筆
zcat SRR1039508_demo_R1.fastq.gz | wc -l                              # 行數除以 4，就是讀序數
zcat SRR1039508_demo_R2.fastq.gz | wc -l                              # R2 要和 R1 一樣

# ── 2. BAM：讀序，加上它在基因體上的位置
samtools view SRR1039508_subset.bam | head -n 3
samtools view SRR1039508_subset.bam | grep SRR1039508.11414111 | head -n 1

# ── 3. 這一段區域有哪些讀序（需要旁邊的 .bai 索引）
samtools view -c SRR1039508_subset.bam 1:11114000-11116000

# ── 4. 檢查碼：確認檔案有沒有傳完整（Mac 請把 md5sum 改成 md5）
md5sum SRR1039508_demo_R1.fastq.gz                                    # 記下這一串
zcat SRR1039508_demo_R1.fastq.gz | md5sum                             # 解開之後的內容，有自己的一串
zcat SRR1039508_demo_R1.fastq.gz | sed 's/^GTGAGGGGCAACAG/ATGAGGGGCAACAG/' | md5sum   # 影片裡那一筆只改掉一個字母，整串就不一樣了
