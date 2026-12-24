# iMAS Raw File Conversion

Batch files and guides for users of the iMAS cloud service (Intelligent Metabolomics Analytical System).

iMAS reads mzXML and mzML files, not instrument vendor raw files. Please convert your raw files on your own Windows computer with the free ProteoWizard MSConvert, then upload the mzXML files to iMAS and choose "mzXML / mzML format" in Data Import.

## Files

| File | Use |
|---|---|
| `convert_to_mzXML_SMART2.bat` | Batch file for SMART 2 (Professional): `msconvert --32 --mzXML` |
| `convert_to_mzXML_SMART1.bat` | Batch file for SMART 1 (Basic): `msconvert --32 --mzXML --filter "sortByScanTime"` |
| `iMAS_RawConversion_Guide_EN.pdf` | Illustrated step-by-step guide (English) |
| `iMAS_RawConversion_Guide_ZH.pdf` | Illustrated step-by-step guide (Chinese) |

Use the batch file that matches your SMART edition. The two editions use different conversion settings.

## Quick start

1. Install ProteoWizard from https://www.proteowizard.org/download.html (read and accept the license agreements on that page).
2. Copy the batch file into the folder that holds your raw files.
3. Double-click the batch file. The mzXML files are written to the `mzXML` subfolder, and `convert_log.txt` lists the result for each file.

Supported raw data: Thermo .raw, SCIEX .wiff/.wiff2 (with the .wiff.scan file), Shimadzu .lcd, Agilent and Bruker .d folders, Waters .raw folders.

Windows may show a security prompt for batch files downloaded from the internet. Run the file only if you downloaded it from this repository.

## Licenses

- Batch files: MIT License (`LICENSE`).
- Guides (PDF): Creative Commons Attribution 4.0 International (`LICENSE-docs.txt`). Please credit "Institute of Statistical Science, Academia Sinica" when you reuse them.
- ProteoWizard and the vendors' file-reading libraries are **not** included here. They are under their own licenses (ProteoWizard: Apache License 2.0; vendor libraries: the vendors' terms), which you accept when you download ProteoWizard. The batch files only call the msconvert that you installed yourself.

---

# iMAS 原始檔轉檔

提供 iMAS 雲端服務（智慧型代謝體學解析系統）使用者的轉檔批次檔與說明。

iMAS 讀取 mzXML 與 mzML 檔，不能直接讀取儀器廠商的原始檔。請在自己的 Windows 電腦上，用免費的 ProteoWizard MSConvert 轉成 mzXML，再上傳到 iMAS，在 Data Import 點選 "mzXML / mzML format"。

## 檔案

| 檔案 | 用途 |
|---|---|
| `convert_to_mzXML_SMART2.bat` | SMART 2（專業版）用的批次檔：`msconvert --32 --mzXML` |
| `convert_to_mzXML_SMART1.bat` | SMART 1（基礎版）用的批次檔：`msconvert --32 --mzXML --filter "sortByScanTime"` |
| `iMAS_RawConversion_Guide_ZH.pdf` | 圖文說明（中文） |
| `iMAS_RawConversion_Guide_EN.pdf` | 圖文說明（英文） |

請使用與 SMART 版本對應的批次檔，兩個版本的轉檔設定不同。

## 用批次檔轉檔

1. 從 https://www.proteowizard.org/download.html 安裝 ProteoWizard（請閱讀並同意頁面上的授權）。
2. 把批次檔複製到原始檔所在的資料夾。
3. 雙擊批次檔。mzXML 檔會存在 `mzXML` 子資料夾，`convert_log.txt` 記錄每個檔案的轉檔結果。

支援的原始檔：Thermo .raw、SCIEX .wiff／.wiff2（需有 .wiff.scan 檔）、Shimadzu .lcd、Agilent 與 Bruker 的 .d 資料夾、Waters 的 .raw 資料夾。

Windows 可能對從網路下載的批次檔顯示安全性提示；請確認檔案是從本 repository 下載後再執行。

## 授權

- 批次檔：MIT 授權（`LICENSE`）。
- 圖文說明（PDF）：創用 CC 姓名標示 4.0 國際（`LICENSE-docs.txt`），重製或改作時請標示「中央研究院統計科學研究所」。
- 這裡**沒有**附 ProteoWizard 或廠商的讀檔程式庫。它們有各自的授權（ProteoWizard：Apache License 2.0；廠商程式庫：各廠商的條款），由使用者在下載 ProteoWizard 時接受。批次檔只呼叫您自己安裝的 msconvert。
