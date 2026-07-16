FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"

SRC_URI:append = " \
    file://fw_env_wp6000.config \
"

do_install:append() {
    install -d ${D}${sysconfdir}
    install -m 644 ${UNPACKDIR}/fw_env_wp6000.config ${D}${sysconfdir}/fw_env.config
	install -m 644 ${DEPLOY_DIR_IMAGE}/u-boot-imx-initial-env-sd ${D}${sysconfdir}/u-boot-initial-env
}
