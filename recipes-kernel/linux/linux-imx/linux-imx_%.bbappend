# Copyright 2022 phoenixcontact

# Explicitly use ${THISDIR} directly to avoid path duplication
FILESEXTRAPATHS:prepend := "${THISDIR}:${THISDIR}/device-trees:${THISDIR}/device-trees/wp6000:"



SRC_URI:append = " \
    file://tpm.cfg \
    file://wp6000.cfg \
\
    file://imx8mp-scm183-g070ace.dtsi;subdir=kernel-source/arch/arm64/boot/dts/freescale \
    file://imx8mp-scm183-g101ice.dtsi;subdir=kernel-source/arch/arm64/boot/dts/freescale \
    file://imx8mp-scm183-g101ean02.dtsi;subdir=kernel-source/arch/arm64/boot/dts/freescale \
    file://imx8mp-scm183-g121ice.dtsi;subdir=kernel-source/arch/arm64/boot/dts/freescale \
    file://imx8mp-scm183-g156hce.dtsi;subdir=kernel-source/arch/arm64/boot/dts/freescale \
    file://imx8mp-scm183-g185han01.dtsi;subdir=kernel-source/arch/arm64/boot/dts/freescale \
    file://imx8mp-scm183-g215hcj.dtsi;subdir=kernel-source/arch/arm64/boot/dts/freescale \
    file://imx8mp-scm183-mfgtool.dts;subdir=kernel-source/arch/arm64/boot/dts/freescale \
    file://imx8mp-scm183-scb122.dts;subdir=kernel-source/arch/arm64/boot/dts/freescale \
    file://imx8mp-scm183.dts;subdir=kernel-source/arch/arm64/boot/dts/freescale \
    file://imx8mp-wp6070.dts;subdir=kernel-source/arch/arm64/boot/dts/freescale \
    file://imx8mp-wp6070r.dts;subdir=kernel-source/arch/arm64/boot/dts/freescale \
    file://imx8mp-wp6101.dts;subdir=kernel-source/arch/arm64/boot/dts/freescale \
    file://imx8mp-wp6101r.dts;subdir=kernel-source/arch/arm64/boot/dts/freescale \
    file://imx8mp-wp6121.dts;subdir=kernel-source/arch/arm64/boot/dts/freescale \
    file://imx8mp-wp6121r.dts;subdir=kernel-source/arch/arm64/boot/dts/freescale \
    file://imx8mp-wp6156.dts;subdir=kernel-source/arch/arm64/boot/dts/freescale \
    file://imx8mp-wp6156r.dts;subdir=kernel-source/arch/arm64/boot/dts/freescale \
    file://imx8mp-wp6185.dts;subdir=kernel-source/arch/arm64/boot/dts/freescale \
    file://imx8mp-wp6215.dts;subdir=kernel-source/arch/arm64/boot/dts/freescale \
\
    file://wp6000/0001-feat-add-usb-test-pattern-function.patch \
    file://wp6000/0002-eeti-usb-touch-patch-wrynose.patch \
    file://wp6000/0006-single-color-boot-screen-wrynose.patch \
    file://wp6000/0007-feat-support-1920-1080-boot-logo.patch \
    file://wp6000/0012-proximity-sensor-fix-wrynose.patch \
    file://wp6000/0015-retry-mechanism-to-check-vcnl4200-sensor-wrynose.patch \
    file://wp6000/1001-Makefile-adding-wp6000-targets.patch \
    file://wp6000/1002-updates-for-lvds-timings-wrynose.patch \
    file://wp6000/1003-adjust-rtl8211f-led-behavior-for-wp6000-wrynose.patch \
"
#    wp6000/0001-feat-add-usb-test-pattern-function.patch 
#    wp6000/0002-feat-support-eeti-usb-touch.patch 
#    wp6000/0006-feat-add-single-color-boot-screen.patch 
#    wp6000/0007-feat-support-1920-1080-boot-logo.patch 
#    wp6000/0012-fix-fix-proximity-sensor-does-not-work-issue.patch 
#    wp6000/0015-fix-add-retry-mechanism-to-check-vcnl4200-sensor.patch 
#    wp6000/1001-Makefile-patches-for-wp6000-dtbs.patch 
#    wp6000/1002-panel-simple.c-updates-for-wp6000-lvds-timings.patch 
#    wp6000/1003-adjust-realtek-rtl8211f-led-config-to-match-phy.patch 
#rs485-wp6000-wrynose.patch
SRC_URI:append = " file://manual-wrynose-rs485-support-for-wp6000.patch \
    file://0001-fix-duplicate-innolux-panel-definition.patch \
    file://0002-add-custom-imx8mp-scm183-device-tree.patch \
    file://0003-add-wp6000-device-trees.patch \
    file://0004-add-wp6000-dtsi-files.patch \
"

