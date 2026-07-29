DESCRIPTION = "eGTouch User Space Driver"
LICENSE = "CLOSED"

SRC_URI = "file://eCalib \
           file://eGTouchD \
           file://eGTouchD.service \
           file://eGTouchL.ini \
           file://52-egalax-virtual-libinput.conf \
"

# Add this line here to satisfy the modern Wrynose unpack paths
S = "${UNPACKDIR}"

do_install() {
    install -d ${D}${bindir}
    install -d ${D}${sysconfdir}
    install -d ${D}${systemd_system_unitdir}
    install -d ${D}${datadir}/X11/xorg.conf.d
    install -m 0755 ${UNPACKDIR}/eCalib ${D}${bindir}
    install -m 0755 ${UNPACKDIR}/eGTouchD ${D}${bindir}
    install -m 0755 ${UNPACKDIR}/eGTouchL.ini ${D}${sysconfdir}
    install -m 0644 ${UNPACKDIR}/eGTouchD.service ${D}${systemd_system_unitdir}
    install -m 0755 ${UNPACKDIR}/52-egalax-virtual-libinput.conf ${D}${datadir}/X11/xorg.conf.d
}

FILES:${PN} += "${datadir}/X11/xorg.conf.d"

inherit systemd
SYSTEMD_SERVICE:${PN} = "eGTouchD.service"
SYSTEMD_AUTO_ENABLE = "enable"

RDEPENDS:${PN} = "libx11 libxrandr alsa-lib libxinerama"
