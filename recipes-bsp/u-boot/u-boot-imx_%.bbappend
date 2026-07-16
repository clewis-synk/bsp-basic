# Copyright 2024 phoenixcontact

FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}/wp6000:"

SRC_URI:append = " \
    file://0001-feat-support-SCM183-board.patch \
    file://0002-feat-save-bootloader-default-environment-variables-t.patch \
    file://0003-fix-disable-MMC-UHS-support-to-avoid-boot-fail-from-.patch \
    file://0004-feat-support-WP6000-rugged.patch \
    file://0005-feat-burn-the-GP5_LOCK-fuse-at-u-boot-booting.patch \
    file://0006-feat-add-logic-to-select-the-device-tree-based-on-se.patch \
    file://0007-fix-adjust-USDHC2-drive-strength-to-resolve-compatib.patch \
"

SCMVERSION = "n"
SOURCE_DATE_EPOCH = "${@int(time.time())}"

CVE_PRODUCT = "u-boot"