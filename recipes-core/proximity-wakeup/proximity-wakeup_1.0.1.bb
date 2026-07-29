DESCRIPTION = "Proximity Wakeup"
LICENSE = "CLOSED"

SRC_URI = " \
           file://proximity-wakeup.service \
           file://proximity_wakeup.sh \
"

# Add this line here to satisfy the modern Wrynose unpack paths
S = "${UNPACKDIR}"

do_install() {
    install -d ${D}${bindir}
    install -d ${D}${systemd_system_unitdir}
    install -m 0755 ${UNPACKDIR}/proximity_wakeup.sh ${D}${bindir}
    install -m 0644 ${UNPACKDIR}/proximity-wakeup.service ${D}${systemd_system_unitdir}
}

FILES:${PN} += "${systemd_system_unitdir}/proximity-wakeup.service"

inherit systemd
SYSTEMD_SERVICE:${PN} = "proximity-wakeup.service"
SYSTEMD_AUTO_ENABLE = "enable"
