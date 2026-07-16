#   bitbake ...-image-... -c populate_mfgtool

FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

UUU_EXTRA_BINARIES ??= ""

DEPENDS:append = " uuu-bin "

#the "do_build" task is the default that runs when you call simply "bitbake pxc-image-base"
do_build[depends] += "${PN}:do_populate_mfgtool"


# KLUDGE:  MFGTOOLCONFIG doesn't use SRC_URI,
#           so patch in generate_mfgtool_bundle
generate_mfgtool_bundle:prepend() {
    set_image_type
    set_sgdisk_size
}

# configure populate_mfgtool class that packages UUU binaries
# see meta-freescale/classes/image_populate_mfgtool.bbclass for details
MFGTOOLCONFIG = "wp6000_emmc.uuu"

#These files are bitbaked by the following recipes. Some of them copy their artifacts to
# the deploy directory in the do_deploy task, others use do_image_complete
#   fsl-image-mfgtool-initramfs bakes   fsl-image-mfgtool-initramfs-${MACHINE}.cpio.zst.u-boot
#   linux-imx                   bakes   Image
#   linux-imx                   bakes   imx8mp-scm183-mfgtool.dtb
#   wp6000-u-boot-scr           bakes   boot.scr
#   imx-boot                    bakes   imx-boot
#   image-base (${PN})      bakes   ${PN}-${MACHINE}.rootfs.tar.gz

#note the "," separating the task dependencies from the file list. Kinda weird format but it is what it is
MFGTOOLCONFIG[wp6000_emmc.uuu] = " \
    fsl-image-mfgtool-initramfs:do_image_complete \
    linux-imx:do_deploy \
    wp6000-u-boot-scr:do_deploy \
    imx-boot:do_deploy \
    ${PN}:do_image_complete \
    , \
    boot.scr \
    Image \
    imx-boot \
    ${PN}-${MACHINE}.rootfs.tar.gz \
    ${UUU_EXTRA_BINARIES} \
    fsl-image-mfgtool-initramfs-${MACHINE}.cpio.zst.u-boot \
    imx8mp-scm183-mfgtool.dtb \
"
