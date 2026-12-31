# 更新這個倉庫的步驟

給負責更新的人看。來下載檔案的人不用讀這一頁。

## 版本號怎麼加

版本號有三個數字，例如 `v0.2.1`。只加其中一個，它右邊的數字歸零。

| 哪一個數字 | 什麼時候加 | 例子 |
|---|---|---|
| 第一個 | 資料夾、檔名或課號改了，照舊說明會找不到檔案；或是主線 42 課第一次全部放齊 | v0.9.3 → v1.0.0 |
| 第二個 | 加了新的課、新的檔案，或是改了程式，跑出來的數字會不一樣 | v0.1.2 → v0.2.0 |
| 第三個 | 改錯字、改說明、修小錯，跑出來的數字不變 | v0.1.0 → v0.1.1 |

## 每次更新照這個順序

1. **改檔案。** 一次提交只做一件事，提交說明用中文寫清楚，例如「1-2：修正說明裡的檔名」。
2. **重跑改過的程式。** 在乾淨的資料夾跑，數字要和說明裡的「跑出來應該長這樣」一樣。不一樣就一起改，並寫進版本紀錄。
3. **寫 [CHANGELOG.md](CHANGELOG.md)。** 新的放最上面，標題照 `## v0.1.0（2026-12-31）` 的寫法。寫日期、版本、課號、改了什麼、為什麼改。用新手看得懂的話。
4. **檢查：** `python3 tools/check_repo.py`，要看到「都沒問題」。
5. **推上去：** `git push origin main`。
6. **發布：** 在倉庫首頁上面按 **Actions**，左邊選「發布新版本」，按右邊的 **Run workflow**，再按一次綠色的 **Run workflow**。它會自己檢查、打包每一課、加上版本標籤，建立新的 Release。這個按鈕要有人按才會跑。
7. **下載回來再試一次。** 從 Release 下載 zip，解壓縮，跑一次。

每一版都會附上全部的課，沒改的課也有，因為影片說明欄用的是「最新版」的連結，少附一課，那一課的連結就會失效。

```text
最新版（貼在影片說明欄）：…/releases/latest/download/1-2-r-or-python.zip
固定某一版：…/releases/download/v0.1.0/1-2-r-or-python.zip
```

倉庫是私人的時候，別人打不開這些連結。

## 不可以做的事

- 不改寫已經推上去的紀錄（不 force push）。
- 不移動、不刪除已經有的標籤和 Release，也不換掉裡面的檔案。發現錯誤就出新的版本。

## 加一課的時候

- 資料夾放在主題下面，名稱是「課號-英文短名」，例如 `02-first-analysis/2-1-r-basics`。課號要和影片一樣。
- 檔名和資料夾名稱只用英文、數字、`-`、`_`。中文檔名在有些電腦上讀不進 R。
- 改檔名的時候，程式、說明和講義裡的檔名都要一起改。
- 每一課都要有 `README.md`，照主題 1 的格式：影片連結、這裡有什麼、怎麼跑、跑出來應該長這樣、在哪裡試過、資料從哪裡來。
- 影片還沒上架就寫「影片準備中」，不要先編連結。
- 新的公開資料要查清楚能不能再分享，寫進 [DATA-SOURCES.md](DATA-SOURCES.md)。不確定就不要放檔案，改放下載的指令。
- 超過 20 MB 的資料不要放進倉庫，改放下載的指令，或另外找地方放。
- 放好之後，更新首頁的課程表。
- 不要放：小問題的答案、論文全文、製作影片的檔案、私人的網頁連結、任何人的個人資料。

主題資料夾的名稱：

`01-intro`、`02-first-analysis`、`03-computer-basics`、`04-raw-data-to-counts`、`05-public-data-and-papers`、`06-single-cell-basics`、`07-single-cell-advanced`、`08-bulk-advanced`、`09-spatial`、`10-variants`、`11-cancer-genomics`、`12-epigenomics`、`13-proteomics`、`14-multiomics`、`15-machine-learning`、`16-reproducibility`、`17-research-practice`、`18-microbiome`、`19-evolution-and-sequences`、`20-protein-structure`、`22-breast-cancer-project`、`23-tumor-cells`、`24-mutations-and-evolution`、`25-cell-lines-and-drugs`

## 工具

| 檔案 | 做什麼 |
|---|---|
| `tools/check_repo.py` | 檢查檔名、大小、連結和說明 |
| `tools/make_release_zips.py` | 把每一課打包成 zip，放在 `dist/` |
| `tools/release_notes.py` | 從版本紀錄做出 Release 的說明 |
| `.github/workflows/release.yml` | 「發布新版本」那個按鈕 |
