FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"

SRC_URI:append = " \
    file://0001-feat-on-off-screensaver-when-weston-into-idle-or-wak.patch \
    file://0002-feat-avoid-to-register-null-cursor-pointer-to-cause-.patch \
    file://0003-feat-revert-compositor-drm-Met-process-stuck-when-do.patch \
    file://0004-fix-resolve-screensaver-can-not-work-by-weston.patch \
"
