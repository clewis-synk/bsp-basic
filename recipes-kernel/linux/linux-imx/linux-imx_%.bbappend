# Copyright 2022 phoenixcontact

# 1. Point to the recipe folder root (NOT inside device-trees)
FILESEXTRAPATHS:prepend := "${THISDIR}:"

# 2. Reference the whole directory instead of wildcards
SRC_URI:append = " \
    file://device-trees \
"

# 3. Explicitly copy the files into the kernel's build space
do_configure:append() {
    # Dynamically determine the unpack location used by your Yocto version
    if [ -n "${UNPACKDIR}" ] && [ -d "${UNPACKDIR}" ]; then
        DT_SRC_DIR="${UNPACKDIR}/device-trees"
    else
        DT_SRC_DIR="${WORKDIR}/device-trees"
    fi

    # Inject the source files into the Freescale kernel directory structure
    if [ -d "${S}/arch/arm64/boot/dts/freescale" ]; then
        cp ${DT_SRC_DIR}/imx8mp* ${S}/arch/arm64/boot/dts/freescale/
        cp ${DT_SRC_DIR}/*.cfg ${WORKDIR}/
    else
        bbfatal "Kernel source tree directory arch/arm64/boot/dts/freescale not found!"
    fi
}
