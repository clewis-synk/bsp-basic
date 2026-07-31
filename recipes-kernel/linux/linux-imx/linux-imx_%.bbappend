# Copyright 2022 phoenixcontact
FILESEXTRAPATHS:prepend := "${THISDIR}:"

SRC_URI:append = " \
    file://device-trees/imx8mp-wp6070.dts \
    file://device-trees/imx8mp-wp6070r.dts \
    file://device-trees/imx8mp-scm183-scb122.dts \
    file://device-trees/imx8mp-scm183-g070ace.dtsi \
"

do_configure:append() {
    if [ -n "${UNPACKDIR}" ] && [ -d "${UNPACKDIR}" ]; then
        DT_SRC_DIR="${UNPACKDIR}/device-trees"
    else
        DT_SRC_DIR="${WORKDIR}/device-trees"
    fi

    if [ -d "${S}/arch/arm64/boot/dts/freescale" ]; then
        bbnote "Injecting Phoenix Contact hardware files into the kernel..."
        cp ${DT_SRC_DIR}/imx8mp* ${S}/arch/arm64/boot/dts/freescale/
    else
        bbfatal "Kernel source tree directory missing!"
    fi
}
