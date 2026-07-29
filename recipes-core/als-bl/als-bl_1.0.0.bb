DESCRIPTION = "Light Sensor & Backlight Control"
LICENSE = "CLOSED"

SRC_URI = " \
           file://als-bl.service \
           file://als_bl.sh \
"

# Add this line here to satisfy the modern Wrynose unpack paths
S = "${UNPACKDIR}"

do_install() {
    install -d ${D}${bindir}
    install -d ${D}${systemd_system_unitdir}
    install -m 0755 ${UNPACKDIR}/als_bl.sh ${D}${bindir}
    install -m 0644 ${UNPACKDIR}/als-bl.service ${D}${systemd_system_unitdir}
}

FILES:${PN} += "${systemd_system_unitdir}/als-bl.service"
