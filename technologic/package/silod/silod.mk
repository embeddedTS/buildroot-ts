################################################################################
#
# silod
#
################################################################################

SILOD_VERSION = ba7e8227f8afac0941ee19c6d249191cfe4586f3
SILOD_SITE = $(call github,embeddedTS,silod,$(SILOD_VERSION))
SILOD_LICENSE = MIT

define SILOD_INSTALL_INIT_SYSV
	$(INSTALL) -D -m 755 \
	  $(BR2_EXTERNAL_TECHNOLOGIC_PATH)/package/silod/S99silod \
	  $(TARGET_DIR)/etc/init.d/S99silod
endef

define SILOD_INSTALL_CONFIG
	$(INSTALL) -D -m 0644 $(@D)/silo.toml.example \
		$(TARGET_DIR)/etc/silod/silo.toml
endef
SILOD_POST_INSTALL_TARGET_HOOKS += SILOD_INSTALL_CONFIG

$(eval $(cargo-package))
