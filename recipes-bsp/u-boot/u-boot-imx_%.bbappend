# Copyright 2024 phoenixcontact

FILESEXTRAPATHS:prepend := "${THISDIR}/${BPN}/wp6000:"
FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"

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
"
SCMVERSION = "n"
SOURCE_DATE_EPOCH = "${@int(time.time())}"

CVE_PRODUCT = "u-boot"

# Fix the modern binman packaging failure by mapping your custom board targets onto NXP's stable EVK blueprint rules
do_compile:prepend:wp6000() {
    TARGET_DT_DIR="${S}/arch/arm/dts"
    if [ -f "${TARGET_DT_DIR}/imx8mp-evk-u-boot.dtsi" ]; then
        echo "Overriding legacy packaging geometry blueprints with modern EVK layout maps"
        cp "${TARGET_DT_DIR}/imx8mp-evk-u-boot.dtsi" "${TARGET_DT_DIR}/imx8mp-scm183-u-boot.dtsi"
    fi
}

do_configure:append() {
    # 1. Force enable target board option inside the defconfig file
    TARGET_DEFCONFIG="${S}/configs/imx8mp_scm183_defconfig"
    if [ -f "$TARGET_DEFCONFIG" ]; then
        echo "Injecting board target selection parameter into defconfig source"
        sed -i '/CONFIG_TARGET_IMX8MP_SCM183/d' "$TARGET_DEFCONFIG"
        echo "CONFIG_TARGET_IMX8MP_SCM183=y" >> "$TARGET_DEFCONFIG"
    fi

    # 2. Fix the missing imx_env.h file error for the preprocessor
    GLOBAL_INCLUDE_DIR="${S}/include"
    if [ -d "$GLOBAL_INCLUDE_DIR" ] && [ ! -f "$GLOBAL_INCLUDE_DIR/imx_env.h" ]; then
        echo "Creating fallback stub file for imx_env.h to satisfy include guards"
        touch "$GLOBAL_INCLUDE_DIR/imx_env.h"
    fi

    # 3. Strip out the broken vendor macro block and rewrite a clean copy at the bottom of the header
    TARGET_HEADER="${S}/include/configs/imx8mp_scm183.h"
    if [ -f "$TARGET_HEADER" ]; then
        echo "Cleaning up environment layout macro syntax errors safely..."
        # Remove the final closing #endif line and any trailing junk
        sed -i '$d' "$TARGET_HEADER"
        
        cat << 'EOF' >> "$TARGET_HEADER"

/* Clean environment string macro override to resolve syntax errors */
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

    # 4. Force inject the missing SDRAM and driver definitions globally into the autoconf header file
    TARGET_AUTOCONF="${B}/include/generated/autoconf.h"
    if [ -f "$TARGET_AUTOCONF" ]; then
        echo "Injecting missing global fallback definitions into autoconf header..."
        cat << 'EOF' >> "$TARGET_AUTOCONF"

/* Fallback parameters for SCM183 / WP6000 target board initialization layout */
#ifndef PHYS_SDRAM
#define PHYS_SDRAM 0x40000000
#endif
#ifndef PHYS_SDRAM_1
#define PHYS_SDRAM_1 0x40000000
#endif
#ifndef CFG_SYS_SDRAM_BASE
#define CFG_SYS_SDRAM_BASE 0x40000000
#endif
#ifndef PHYS_SDRAM_SIZE
#define PHYS_SDRAM_SIZE 0x80000000
#endif
#ifndef CONFIG_SYS_MMCSD_RAW_MODE_U_BOOT_SECTOR
#define CONFIG_SYS_MMCSD_RAW_MODE_U_BOOT_SECTOR 0x300
#endif
#ifndef CFG_SYS_FSL_SEC_ADDR
#define CFG_SYS_FSL_SEC_ADDR 0x31400000
#endif
EOF
    fi

    # 5. Disable CONFIG_LTO in bootloader configuration to avoid link errors
    if [ -f "${B}/.config" ]; then
        echo "Disabling CONFIG_LTO in bootloader configuration"
        sed -i 's/CONFIG_LTO=y/CONFIG_LTO=n/' "${B}/.config"
        echo "CONFIG_LTO=n" >> "${B}/.config"
    fi
}

SRC_URI += "file://0001-fix-incorporate-native-lpddr4-timing-sheets-into-scm.patch"

# Forcefully strip LTO optimization flags out of the compilation environment
OECMAKE_C_FLAGS:remove = "-flto"
OECMAKE_CXX_FLAGS:remove = "-flto"
OECMAKE_LDFLAGS:remove = "-flto"

# # Force U-Boot's internal make config variables to ignore LTO entirely
# EXTRA_OEMAKE:append = " CONFIG_LTO=n NO_LTO=1"

# # Completely override and nullify any inherited LTO flag variables
# UBOOT_LTO = "0"
