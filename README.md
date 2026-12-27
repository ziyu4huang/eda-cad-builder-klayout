# eda-cad-builder-klayout

[eda-cad-builder](https://github.com/ziyu4huang/eda-cad-builder) 的 **external repo**:
KLayout 的 pip wheel 快照(Python API 模組),離線安裝進套件自建的 CPython 3.12。

## 為什麼 external

KLayout 原始碼 371 MB、完整自建需要 Qt;而各平台都有官方 wheel(~20–28 MB)。
core repo 只放「可從原始碼離線重建」的工具本體,這類以預建二進位取得的元件切到
external repo,core 以 commit pin 引用(契約見 core 的 `docs/external-repos.md`)。

## 內容

| wheel | 平台 |
|---|---|
| `klayout-0.30.14-cp312-cp312-macosx_11_0_arm64.whl` | macOS arm64 |
| `klayout-0.30.14-cp312-cp312-macosx_10_13_x86_64.whl` | macOS x86_64 |
| `klayout-0.30.14-cp312-cp312-manylinux_2_27_aarch64.manylinux_2_28_aarch64.whl` | Linux arm64(glibc ≥ 2.28)|
| `klayout-0.30.14-cp312-cp312-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl` | Linux x86_64(glibc ≥ 2.28)|

每個 wheel 的 sha256 記於 [MANIFEST.sha256](MANIFEST.sha256)(取自 PyPI 發佈的 digest)。
wheel **未經修改**,直接重新散布。

## 用法(離線端)

```bash
./install.sh /path/to/oss-eda-suite        # 解進 <prefix>/lib/python3.12/site-packages
source /path/to/oss-eda-suite/environment
python3 -c 'import klayout.db as db; print(db.__version__ if hasattr(db, "__version__") else "ok")'
```

## 能力邊界(實測 0.30.14 / darwin arm64,裝進 eda-cad-builder 自建 CPython 3.12.16)

- ✓ `klayout.db`(GDS/OASIS 讀寫、幾何運算、量測與 DRC 類 `Region.*_check`)、`klayout.rdb`、
  `klayout.lib`(PEX)、`klayout.lay`(`LayoutView` / `LayoutViewBase`)、`klayout.pya` 相容層。
- ✗ **沒有 `klayout` 命令列執行檔、沒有 GUI 應用程式、沒有 console entry point**。
  以 `klayout -b -r deck.lydrc` 形式呼叫的現成 DRC deck(含 ORFS 內附者)需要另備
  官方 binary 或自建 — 那也放本 repo,core 不背。

## 授權

KLayout © KLayout.de Matthias Kötter,GPL-3.0-or-later。wheel 內含授權聲明
(`klayout-<ver>.dist-info/licenses`)。

全文([GPL-3.0](LICENSE))取自 wheel 內的 `klayout-0.30.14.dist-info/licenses/LICENSE`(逐字);本 repo 的
`install.sh` 與說明以 GPL-3.0-or-later 一併授權。
