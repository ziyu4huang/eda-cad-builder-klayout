#!/usr/bin/env bash
# install.sh <python-prefix>  — 把對應平台的 wheel 解進 <prefix>/lib/python3.12/site-packages
# 不需要 pip,也不需要 unzip(本套件的 CPython 不含 ensurepip;wheel 就是 zip,用 python -m zipfile)。
# 離線、無網路。平台依 uname 自動選擇。
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
prefix="${1:?用法: install.sh <python-prefix>}"
sp="$prefix/lib/python3.12/site-packages"
mkdir -p "$sp"
ver=$(sed -n 's/^klayout_version=//p' "$here/VERSION")
tag=$(sed -n 's/^python_tag=//p' "$here/VERSION")
case "$(uname -s)/$(uname -m)" in
    Darwin/arm64)    plat="macosx_11_0_arm64" ;;
    Darwin/x86_64)   plat="macosx_10_13_x86_64" ;;
    Linux/aarch64)   plat="manylinux_2_27_aarch64.manylinux_2_28_aarch64" ;;
    Linux/x86_64)    plat="manylinux_2_27_x86_64.manylinux_2_28_x86_64" ;;
    *) echo "不支援的平台: $(uname -s)/$(uname -m)" >&2; exit 2 ;;
esac
whl="klayout-$ver-$tag-$tag-$plat.whl"
(cd "$here" && shasum -a 256 -c --quiet MANIFEST.sha256 2>/dev/null || (cd "$here" && shasum -a 256 -c MANIFEST.sha256 >/dev/null))
# 用套件自己的 python 解 zip:離線前置清單沒有 unzip(兩平台都有 python)
"$prefix/bin/python3" -m zipfile -e "$here/wheels/$whl" "$sp"
echo "installed: $whl -> $sp"
