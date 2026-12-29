#
# Copyright (C) 2018 The LineageOS Project
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#      http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit from device.mk
$(call inherit-product, $(LOCAL_PATH)/device.mk)

# Inherit some common Lineage stuff.
$(call inherit-product, vendor/custom/config/common_full_phone.mk)

IS_PHONE := true

PRODUCT_BUILD_PROP_OVERRIDES := \
    DeviceName=XQ-EC72 \
    DeviceProduct=XQ-EC72 \
    SystemDevice=XQ-EC72 \
    SystemName=XQ-EC72 \
    BuildFingerprint=Sony/XQ-EC72/XQ-EC72:16/69.2.A.4.138/069002A004013801394738713:user/release-keys \
    BuildSystemFingerprint=Sony/XQ-EC72/XQ-EC72:16/69.2.A.4.138/069002A004013801394738713:user/release-keys \
    BuildDesc="XQ-EC72-user 16 69.2.A.4.138 069002A004013801394738713 release-keys"

PRODUCT_NAME := custom_pdx245
PRODUCT_DEVICE := pdx245
PRODUCT_MANUFACTURER := Sony
PRODUCT_BRAND := Sony
PRODUCT_MODEL := XQ-EC72

PRODUCT_SYSTEM_NAME := XQ-EC72
PRODUCT_SYSTEM_DEVICE := XQ-EC72

PRODUCT_GMS_CLIENTID_BASE := android-sonymobile


# PixelOS / GMS flags
TARGET_SCREEN_WIDTH := 1080
WITH_GMS_AICORE := true

# Sony Xperia 1 VI stock extras (incl. ServiceMenu & DeviceInfo)
$(call inherit-product, vendor/sony/pdx245-extras/pdx245-extras.mk)

# Sony device identity properties required by Game Enhancer and Sony apps
PRODUCT_PRODUCT_PROPERTIES += \
    ro.semc.product.device=EC \
    ro.semc.product.model=XQ-EC72 \
    ro.semc.ms_type_id=PM-1492-BV \
    ro.semc.version.sw_revision=69.2.A.4.138 \
    ro.semc.version.sw_variant=GLOBAL-C2 \
    ro.semc.version.sw_type=user \
    ro.semc.content.number=PA5

# Sony display (Creator Mode / ColorGamut / 120Hz) & audio properties
PRODUCT_SYSTEM_PROPERTIES += \
    ro.sys.colorgamut.supported=true \
    persist.sony.colorgamut.mode=1 \
    persist.sony.colorgamut.current.mode=1 \
    persist.sony.automaster.mode=true \
    persist.sony.display.dynamic_tone_mapping.mode=true \
    persist.sony.display.adaptive_color.mode=true \
    persist.sony.display.recommended_settings=false \
    persist.sony.user_fpsmode=true \
    persist.vendor.camera.privapp.list=jp.co.sony.mc.cameraapp,org.codeaurora.snapcam \
    ro.launcher.blur.appLaunch=0 \
    ro.mediacodec.min_sample_rate=7350 \
    ro.mediacodec.max_sample_rate=2822400 \
    ro.audio.max_fast_tracks=16 \
    sys.enable.doze_mode=1 \
    sys.enable_grip_rejection=0

PRODUCT_SYSTEM_EXT_PROPERTIES += \
    ro.audio.ihaladaptervendorextension_enabled=true \
    ro.vendor.audio.setting_ui_version=3

PRODUCT_PACKAGES += \
    SonyPdx245DisplayFrameworksOverlay \
    FilesPrebuilt

$(call inherit-product-if-exists, vendor/lineage-priv/keys/keys.mk)

PRODUCT_ODM_PROPERTIES += \
    ro.odm.service.fpscontroller.supported=true

PRODUCT_VENDOR_PROPERTIES += \
    ro.audio.spatializer_enabled=true \
    ro.vendor.audio.frame_count_needed_constant=16384 \
    ro.vendor.dolby.dax.version=DAX3_3.13.0.9_r1 \
    vendor.360ra.effect=1 \
    vendor.audio.dolby.ds2.enabled=false \
    vendor.audio.dolby.ds2.hardbypass=false
PRODUCT_VENDOR_PROPERTIES += \
    vendor.perfagent.product.name=pdx245

PRODUCT_SYSTEM_PROPERTIES += \
    persist.service.xrfm.mode=1

PRODUCT_SYSTEM_EXT_PROPERTIES += \
    ro.sys.thermal.incoming_call=ON \
    ro.sys.thermal.notify_5g_notification=ON \
    ro.sys.thermal.notify_chargeoff=ON \
    ro.sys.thermal.notify_iec_notification=ON \
    ro.sys.thermal.notify_not_auto_dismiss=ON \
    ro.sys.thermal.ambient_temperature_estimation_on=ON

PRODUCT_VENDOR_PROPERTIES += \
    vendor.audio.c2.preferred=true \
    vendor.display.disable_3d_adaptive_tm=1
