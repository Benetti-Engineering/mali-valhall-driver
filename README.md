# Mali Valhall (CSF) kernel driver

This is the Arm Mali Valhall (CSF) kbase kernel driver, release `g29p1-11eac0`, taken from
the [Rockchip Linux kernel](https://github.com/rockchip-linux/kernel)
(`drivers/gpu/arm/valhall`, branch `develop-6.12`) and modified to build
as an external module against mainline kernels.

It exposes the `/dev/mali0` device with the kbase 1.x (CSF) user/kernel
interface, for the proprietary Mali userspace libraries (for example the Rockchip libraries for the Mali-G610 (RK3588)).

Supported GPUs: Mali-G310, G510, G610, G710 and later CSF GPUs.

## Changes compared to the Rockchip kernel

- The Rockchip vendor kernel hooks (OPP selection, system monitor) are
  only used when `CONFIG_ROCKCHIP_OPP` is enabled. On other kernels the
  generic `devicetree` platform is used, with the OPP core scaling the
  clock and the `mali` supply.
- The default configuration of out-of-tree builds is set by `Kbuild`
  (see `drivers/gpu/arm/valhall/Kbuild.defaults`).
- Compatibility with Linux 4.9 to 7.3.

The kernel tree layout is kept, to make it easy to compare with and to
update from the Rockchip kernel.

## Status

Build-tested on arm64 with Linux 4.9, 4.14, 4.19, 5.4, 5.10, 5.15, 6.1, 6.6,
6.12, 6.18 and 7.3 (7.3 also on arm). **Not tested on
hardware yet.**

Page migration is not available with Linux 6.17 and later.

## Kernel configuration

The kernel needs `CONFIG_PM_DEVFREQ`, `CONFIG_DEVFREQ_THERMAL`,
`CONFIG_DEVFREQ_GOV_SIMPLE_ONDEMAND` and `CONFIG_DMA_SHARED_BUFFER`.

The mainline DRM driver for the same GPUs (`CONFIG_DRM_PANTHOR`) must be
disabled or not loaded, as it binds to the same device tree node.

## Device tree

The mainline device tree binding is used: [arm,mali-valhall-csf.yaml](https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/Documentation/devicetree/bindings/gpu/arm,mali-valhall-csf.yaml).

## Firmware

The CSF firmware is not part of this repository: it is a binary
distributed by Arm and the SoC vendors under their own terms. The driver
loads it from `/lib/firmware` when the GPU is first used.

The default file name is `g29p1-11eac0.mali_csffw.bin`. Another name can
be given with the `fw_name=` module parameter or with the
`firmware-name` property of the GPU device tree node.

The driver accepts images with header format version 0.3, for example
`firmware/g610/mali_csffw.bin` of the Rockchip
[libmali](https://github.com/JeffyCN/mirrors/tree/libmali) repository.
This combination is not tested on hardware yet.

## Build and installation

```
make KDIR=<linux build directory> ARCH=<arm|arm64> CROSS_COMPILE=<prefix>
make KDIR=<linux build directory> INSTALL_MOD_PATH=<target directory> modules_install
```

The module is `valhall_kbase.ko`.

## License

GPL-2.0, see `LICENSE`.
