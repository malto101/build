# Qualcomm QCS9075 (Lemans) octa core Kryo 36GB LPDDR4X UFS 2.5GbE USB 3.1 M.2 PCIe
declare -g BOARD_NAME="IQ-9075 EVK"
declare -g BOARD_VENDOR="qualcomm"
declare -g BOARD_MAINTAINER=""
declare -g INTRODUCED="2025"
declare -g BOARDFAMILY="qcs9100"
declare -g KERNEL_TARGET="current"
declare -g KERNEL_TEST_TARGET="current"
declare -g BOOTCONFIG="none"
declare -g IMAGE_PARTITION_TABLE="gpt"

# Boot chain: Qualcomm firmware (XBL -> UEFI, UFS LUN1-5) -> GRUB on the ESP.
# The firmware LUNs must hold a Qualcomm Linux (meta-qcom) boot firmware build.
# grub-ufs exports <image>.efi.img / <image>.rootfs.img for the "efi" (512 MiB)
# and "rootfs" partitions of UFS LUN0, with 4096-byte sectors and ext4 blocks.
declare -g UEFISIZE=512
declare -g BOOT_FDT_FILE="qcom/lemans-evk-el2.dtb"
declare -g GRUB_CMDLINE_LINUX_DEFAULT="rootwait"
enable_extension "grub-ufs"
