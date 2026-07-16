# Copyright 2022 phoenixcontact

FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}/wp6000:"
FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}/device-trees:"

SRC_URI:append = " \
    file://tpm.cfg \
    file://wp6000.cfg \
\
    file://imx8mp-scm183-g070ace.dtsi;subdir=git/arch/arm64/boot/dts/freescale \
    file://imx8mp-scm183-g101ice.dtsi;subdir=git/arch/arm64/boot/dts/freescale \
    file://imx8mp-scm183-g101ean02.dtsi;subdir=git/arch/arm64/boot/dts/freescale \
    file://imx8mp-scm183-g121ice.dtsi;subdir=git/arch/arm64/boot/dts/freescale \
    file://imx8mp-scm183-g156hce.dtsi;subdir=git/arch/arm64/boot/dts/freescale \
    file://imx8mp-scm183-g185han01.dtsi;subdir=git/arch/arm64/boot/dts/freescale \
    file://imx8mp-scm183-g215hcj.dtsi;subdir=git/arch/arm64/boot/dts/freescale \
    file://imx8mp-scm183-mfgtool.dts;subdir=git/arch/arm64/boot/dts/freescale \
    file://imx8mp-scm183-scb122.dts;subdir=git/arch/arm64/boot/dts/freescale \
    file://imx8mp-scm183.dts;subdir=git/arch/arm64/boot/dts/freescale \
    file://imx8mp-wp6070.dts;subdir=git/arch/arm64/boot/dts/freescale \
    file://imx8mp-wp6070r.dts;subdir=git/arch/arm64/boot/dts/freescale \
    file://imx8mp-wp6101.dts;subdir=git/arch/arm64/boot/dts/freescale \
    file://imx8mp-wp6101r.dts;subdir=git/arch/arm64/boot/dts/freescale \
    file://imx8mp-wp6121.dts;subdir=git/arch/arm64/boot/dts/freescale \
    file://imx8mp-wp6121r.dts;subdir=git/arch/arm64/boot/dts/freescale \
    file://imx8mp-wp6156.dts;subdir=git/arch/arm64/boot/dts/freescale \
    file://imx8mp-wp6156r.dts;subdir=git/arch/arm64/boot/dts/freescale \
    file://imx8mp-wp6185.dts;subdir=git/arch/arm64/boot/dts/freescale \
    file://imx8mp-wp6215.dts;subdir=git/arch/arm64/boot/dts/freescale \
\
    file://wp6000/0001-feat-add-usb-test-pattern-function.patch \
    file://wp6000/0006-feat-add-single-color-boot-screen.patch \
    file://wp6000/0007-feat-support-1920-1080-boot-logo.patch \
    file://wp6000/0012-fix-fix-proximity-sensor-does-not-work-issue.patch \
    file://wp6000/0015-fix-add-retry-mechanism-to-check-vcnl4200-sensor.patch;apply=yes \
    file://wp6000/1001-Makefile-patches-for-wp6000-dtbs.patch \
    file://wp6000/1002-panel-simple.c-updates-for-wp6000-lvds-timings.patch \
    file://wp6000/1003-adjust-realtek-rtl8211f-led-config-to-match-phy.patch \
"

SRC_URI:append = " file://wp6000-rs485.patch;apply=yes"
