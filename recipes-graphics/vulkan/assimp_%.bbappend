FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"

SRC_URI:append = " \
    file://CVE-2024-48423-1.patch \
    file://CVE-2024-48423-2.patch \
    file://CVE-2025-2151.patch \
    file://CVE-2025-2152.patch \
    file://CVE-2025-3015.patch \
"

