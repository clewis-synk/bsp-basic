# Freescale i.MX SOC extra configuration udev rules
FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"

SRC_URI:append = " \
    file://50-rtc-hwclock.rules \
"

do_install:append () {
    install -d ${D}${sysconfdir}/udev/scripts/
    install -d ${D}${sysconfdir}/udev/rules.d/
    install -m 0644 ${S}/50-rtc-hwclock.rules ${D}${sysconfdir}/udev/rules.d/50-rtc-hwclock.rules
}

FILES:${PN} += "${bindir}"
