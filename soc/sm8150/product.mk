#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Audio
$(call soong_config_set,mainline_qcom_common_soc,primary_audio_policy_configuration_variant,sm8150)

# DSP
PRODUCT_PACKAGES += \
    hexagonrpcd_adsp_rootpd_phony \
    hexagonrpcd_adsp_sensorspd_phony

# Firmware
PRODUCT_PACKAGES += \
    firmware_ath10k_WCN3990_hw1.0_board-2.bin \
    firmware_ath10k_WCN3990_hw1.0_firmware-5.bin

# Init
PRODUCT_PACKAGES += \
    init.mainline.qcom.sm8150.rc

# QRTR
PRODUCT_PACKAGES += \
    qrtr-cfg
