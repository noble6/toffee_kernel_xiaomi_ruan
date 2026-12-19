# Toffee

Toffee is this Linux 6.6 kernel for the Redmi Pad Pro 5G / POCO Pad 5G
(ruan) packaged as a flashable AnyKernel3 zip, with root built in:

- KernelSU Next 33767 (dev, v3.4.2-412-g637c18ba). Use the manager of
  the same build: an older manager's ksud doesn't apply its settings
  on this kernel.
- SUSFS (KernelSU Next's SUSFS guard, built into the kernel with
  `CONFIG_KSU_SUSFS`, so it needs no module loading)
- NoMount v2.4.0, built in (`CONFIG_NOMOUNT`), for the NoMount
  metamodule: modules load without mounts

## Requirements

A custom ROM (Android 16 or 17) with the stock 5.10 vendor of ruan, for
example crDroid or AxionOS. Toffee doesn't use the ROM's 5.10 modules;
it skips them.

## Installing

Flash the zip from recovery or with a kernel flasher app. It writes:

- the kernel to `boot`, keeping the ROM's ramdisk
- the device tree to `vendor_boot`, and adds `module.ignore_loads=1` to
  its command line

Back up `boot` and `vendor_boot` first. To go back to the ROM's kernel,
flash those two images again.

## Building

```
ruan/build66.sh
toffee/release.sh
```

`release.sh` takes the build from `$O` (default `../out-66`) and writes
`Toffee-<version>-<date>.zip` to `../toffee-out`.
