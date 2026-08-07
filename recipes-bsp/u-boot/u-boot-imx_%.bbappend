# Copyright 2024 phoenixcontact

FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:${THISDIR}/${PN}/wp6000:"

SRC_URI:append = " \
    file://0001-feat-support-SCM183-board.patch \
    file://0002-feat-save-bootloader-default-environment-variables-t.patch \
    file://0003-fix-disable-MMC-UHS-support-to-avoid-boot-fail-from-.patch \
    file://0004-feat-support-WP6000-rugged.patch \
    file://0005-feat-burn-the-GP5_LOCK-fuse-at-u-boot-booting.patch \
    file://0006-feat-add-logic-to-select-the-device-tree-based-on-se.patch \
    file://0007-fix-adjust-USDHC2-drive-strength-to-resolve-compatib.patch \
    file://wp6000/0001-fix-resolve-wrynose-architecture-expressions.patch \
    file://wp6000/0001-fix-hardcode-fallback-memory.patch \
    file://0001-lpddr4-timing-sheets-into-scm-wrynose.patch \
    file://disable-lto.cfg \
"
# Keep compiler tracking uniform
SCMVERSION = "n"
SOURCE_DATE_EPOCH = "${@int(time.time())}"
CVE_PRODUCT = "u-boot"

# Pass native architecture strings cleanly into the toolchain
EXTRA_OEMAKE:append = " CONFIG_SYS_BOARD=\"imx8mp_scm183\" CONFIG_SYS_VENDOR=\"phoenixcontact\" CONFIG_SYS_CONFIG_NAME=\"imx8mp_scm183\""

do_configure:prepend() {
    # 1. Force the global compilation loop to see your exact board folder directly
    GLOBAL_BOARD_MAKEFILE="${S}/board/Makefile"
    if [ -f "$GLOBAL_BOARD_MAKEFILE" ]; then
        if ! grep -q "imx8mp_scm183" "$GLOBAL_BOARD_MAKEFILE"; then
            echo "obj-y += phoenixcontact/imx8mp_scm183/" >> "$GLOBAL_BOARD_MAKEFILE"
        fi
    fi

    # 4. Create an empty imx_env.h file if your legacy driver assumes it exists
    if [ ! -f "${S}/include/imx_env.h" ]; then
        touch "${S}/include/imx_env.h"
    fi
}