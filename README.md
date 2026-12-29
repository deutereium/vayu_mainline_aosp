# vayu mainline vendor image

Builds `vendor.img` for the Xiaomi POCO X3 Pro (vayu, SM8150) on top of
[me-cafebabe's AOSP Mainline](https://github.com/me-cafebabe-aosp-mainline)
device trees and LineageOS 24.0, via GitHub Actions.

Contents:

- `device/xiaomi/vayu_mainline/`: device tree (single-device, modelled on
  `device/qualcomm/qrd8937` and `device/xiaomi/mi7150-mainline`).
- `soc/sm8150/`: SM8150 family files to be copied into
  `device/mainline/qcom-common/soc/sm8150/` (the upstream tree has no
  SM8150 family yet).
- `.github/workflows/build-vendor.yml`: syncs LineageOS 24.0 + mainline
  local manifests, installs the device tree and the SM8150 family, then
  builds `m vendorimage`.

This device tree targets a vendor-only build: `TARGET_NO_KERNEL := true`
because the boot image (header v2, kernel + Tianma DTB, permissive
SELinux) is produced by the separate `deutereium/linux` CI.

## Status

Work in progress / first boot not tested.
