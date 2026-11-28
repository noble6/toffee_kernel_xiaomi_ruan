### Toffee for ruan, AnyKernel3 script

properties() { '
kernel.string=Toffee 6.6 for Redmi Pad Pro 5G / POCO Pad 5G (ruan) by noble6
do.devicecheck=1
do.modules=0
do.systemless=0
do.cleanup=1
do.cleanuponabort=0
device.name1=ruan
device.name2=ruan_global
device.name3=
supported.versions=
supported.patchlevels=
supported.vendorpatchlevels=
'; } # end properties

# boot: the kernel only, the ROM's ramdisk stays as it is
BLOCK=boot;
IS_SLOT_DEVICE=1;
RAMDISK_COMPRESSION=auto;
PATCH_VBMETA_FLAG=auto;

. tools/ak3-core.sh;

split_boot;
flash_boot;

# vendor_boot: Toffee's dtb, and the switch that makes the kernel skip the
# ROM's 5.10 modules (every driver is built in)
BLOCK=vendor_boot;
IS_SLOT_DEVICE=1;
RAMDISK_COMPRESSION=auto;
PATCH_VBMETA_FLAG=auto;

reset_ak;

split_boot;
patch_cmdline "module.ignore_loads" "module.ignore_loads=1";
flash_boot;
