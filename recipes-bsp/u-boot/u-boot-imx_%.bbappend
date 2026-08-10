# Copyright 2024 phoenixcontact

FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:${THISDIR}/${PN}/wp6000:"

SRC_URI:append = " \
    file://0001-feat-migrate-SCM183-WP6000-board-support-to-Wrynose.patch \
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