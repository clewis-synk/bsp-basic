# Copyright 2024 phoenixcontact

FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:${THISDIR}/${PN}/wp6000:"

SRC_URI:append = " \
    file://0001-feat-support-SCM183-board.patch \
    file://0002-feat-save-bootloader-default-environment-variables-t.patch \
    file://0003-fix-disable-MMC-UHS-support-to-avoid-boot-fail-from-.patch \
    file://0004-feat-support-WP6000-rugged.patch \
    file://0005-feat-burn-the-GP5_LOCK-fuse-at-u-boot-booting.patch \
    file://0006-feat-add-logic-to-select-the-device-tree-based-on-se.patch \
    file://0007-fix-adjust-USDHC2-drive-strength-to-resolve-compatib.patch \
    file://wp6000/0001-fix-resolve-wrynose-architecture-expressions.patch \
    file://wp6000/0001-fix-hardcode-fallback-memory.patch \
    file://0001-lpddr4-timing-sheets-into-scm-wrynose.patch \
"
SCMVERSION = "n"
SOURCE_DATE_EPOCH = "${@int(time.time())}"
CVE_PRODUCT = "u-boot"

# Force clean make flags to block LTO compiler optimization crashes globally
EXTRA_OEMAKE:append = " NO_LTO=1 CONFIG_LTO=n"
EXTRA_OEMAKE:remove = "-flto"
LTO:pn-u-boot-imx = ""

# Block toolchain optimizations that trigger memory allocation failures
OECMAKE_C_FLAGS:remove = "-flto"
OECMAKE_CXX_FLAGS:remove = "-flto"
OECMAKE_LDFLAGS:remove = "-flto"

do_configure:prepend() {
    # Fix the missing imx_env.h file error cleanly before configuration starts
    if [ ! -f "${S}/include/imx_env.h" ]; then
        touch "${S}/include/imx_env.h"
    fi
}

do_configure:append() {
    # 1. Force inject our EFI and LTO disabling configurations into the vendor defconfig safely without loops
    TARGET_DEFCONFIG="${S}/configs/imx8mp_scm183_defconfig"
    if [ -f "$TARGET_DEFCONFIG" ]; then
        if ! grep -q "CONFIG_LTO=n" "$TARGET_DEFCONFIG"; then
            echo "Injecting clean LTO and EFI disabling parameters into vendor defconfig..."
            cat << 'EOF' >> "$TARGET_DEFCONFIG"
CONFIG_LTO=n
CONFIG_EFI_LOADER=n
CONFIG_CMD_BOOTEFI=n
CONFIG_CMD_BOOTEFI_BOOTMGR=n
EOF
        fi
    fi

    # 2. SAFETY GUARDED: Only append the macro block if it doesn't already exist to prevent loops
    TARGET_HEADER="${S}/include/configs/imx8mp_scm183.h"
    if [ -f "$TARGET_HEADER" ]; then
        if ! grep -q "CFG_MFG_ENV_SETTINGS_OVERRIDE" "$TARGET_HEADER"; then
            echo "Applying clean environment layout macro syntax fixes..."
            sed -i '$d' "$TARGET_HEADER"
            
            cat << 'EOF' >> "$TARGET_HEADER"

/* CFG_MFG_ENV_SETTINGS_OVERRIDE */
#ifdef CFG_MFG_ENV_SETTINGS
#undef CFG_MFG_ENV_SETTINGS
#endif
#define CFG_MFG_ENV_SETTINGS \
	"initrd_addr=0x43800000\0" \
	"initrd_high=0xffffffffffffffff\0" \
	"emmc_dev=2\0" \
	"sd_dev=1\0"

#endif
EOF
        fi
    fi
}

do_compile:prepend() {
    # Fix the modern binman packaging failure by mapping your custom board targets onto NXP's stable EVK blueprint rules
    TARGET_DT_DIR="${S}/arch/arm/dts"
    if [ -f "${TARGET_DT_DIR}/imx8mp-evk-u-boot.dtsi" ]; then
        cp "${TARGET_DT_DIR}/imx8mp-evk-u-boot.dtsi" "${TARGET_DT_DIR}/imx8mp-scm183-u-boot.dtsi"
    fi
}