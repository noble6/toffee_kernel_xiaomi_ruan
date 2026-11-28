#!/bin/bash
# Package Toffee as an AnyKernel3 zip: toffee/release.sh [output dir]
#
# Builds nothing: run ruan/build66.sh first. Takes the Image and ruan.dtb
# from $O (default ../out-66), fetches AnyKernel3 at a fixed commit and
# writes Toffee-<kernel release>-<date>.zip.
set -e
K=$(cd "$(dirname "$0")/.." && pwd)
O=${O:-$K/../out-66}
OUT=${1:-$K/../toffee-out}
AK3_URL=https://github.com/osm0sis/AnyKernel3.git
AK3_REV=${AK3_REV:-master}

REL=$(cat "$O/include/config/kernel.release")
W=$(mktemp -d)
trap 'rm -rf "$W"' EXIT

git clone -q --depth 1 --branch "$AK3_REV" "$AK3_URL" "$W/ak3"
rm -rf "$W/ak3/.git" "$W/ak3/.github" "$W/ak3/modules" "$W/ak3/patch" "$W/ak3/ramdisk" "$W/ak3/README.md"
cp "$K/toffee/anykernel.sh" "$W/ak3/anykernel.sh"
cp "$O/arch/arm64/boot/Image" "$W/ak3/Image"
cp "$O/arch/arm64/boot/dts/ruan/ruan.dtb" "$W/ak3/dtb"

mkdir -p "$OUT"
ZIP="$OUT/Toffee-$REL-$(date +%Y%m%d).zip"
rm -f "$ZIP"
(cd "$W/ak3" && zip -qr9 "$ZIP" . -x '*.git*')
echo "$ZIP"
