### Toffee for ruan and dizi, AnyKernel3 script

properties() { '
kernel.string=Toffee 6.6 for Redmi Pad Pro / POCO Pad (ruan, dizi) by noble6
do.devicecheck=0
do.modules=0
do.systemless=0
do.cleanup=1
do.cleanuponabort=0
device.name1=
supported.versions=
supported.patchlevels=
supported.vendorpatchlevels=
'; } # end properties

# boot: the kernel only, the ROM's ramdisk stays as it is
BLOCK=boot;
IS_SLOT_DEVICE=1;
RAMDISK_COMPRESSION=auto;
PATCH_VBMETA_FLAG=auto;

# ruan passes the slot (and the device name) through bootconfig, not
# /proc/cmdline, so look there when getprop has nothing, as in recovery
getprop() {
  local v;
  v=$(/system/bin/getprop "$@" 2>/dev/null);
  case "$1" in
    ro.boot.*)
      [ -z "$v" ] && v=$(sed -n "s/^androidboot.${1#ro.boot.} = \"\(.*\)\"$/\1/p" /proc/bootconfig 2>/dev/null);;
  esac;
  if [ -z "$v" ] && [ "$1" = "ro.boot.slot_suffix" ]; then
    case $(/system/bin/bootctl get-current-slot 2>/dev/null) in
      0) v=_a;;
      1) v=_b;;
    esac;
  fi;
  echo "$v";
}

. tools/ak3-core.sh;

case "$(getprop ro.boot.hwname)" in
  ruan) ui_print "Hey there, ruan!";;
  dizi) ui_print "Hey there, dizi!";;
  *) ui_print "Hey there!";;
esac;
ui_print "Unwrapping your Toffee, give it a moment...";

split_boot;
flash_boot;
ui_print "Kernel is in.";

# vendor_boot: Toffee's dtb, and the switch that makes the kernel skip the
# ROM's 5.10 modules, which it doesn't use
BLOCK=vendor_boot;
IS_SLOT_DEVICE=1;
RAMDISK_COMPRESSION=auto;
PATCH_VBMETA_FLAG=auto;

reset_ak;

ui_print "Now the dtb, and a note for the ROM's old modules to sit this one out...";
split_boot;
patch_cmdline "module.ignore_loads" "module.ignore_loads=1";
flash_boot;

ui_print " ";
ui_print "All done. Reboot and enjoy, it's a sweet one.";
ui_print "Rooting with KernelSU Next? Open the manager app once after boot.";
