#
# OpenWrt package for vlmcsd (KMS emulator)
# 源码：https://github.com/tfslabs/vlmcsd
#
include $(TOPDIR)/rules.mk

PKG_NAME:=vlmcsd
PKG_VERSION:=1.0
PKG_RELEASE:=1

PKG_SOURCE:=master.tar.gz
PKG_SOURCE_URL:=https://github.com/tfslabs/vlmcsd/archive/refs/heads
PKG_BUILD_DIR:=$(BUILD_DIR)/$(PKG_NAME)-master
PKG_HASH:=skip
PKG_BUILD_PARALLEL:=1

PKG_LICENSE:=MIT
PKG_LICENSE_FILES:=LICENSE
PKG_MAINTAINER:=yangchlin

include $(INCLUDE_DIR)/package.mk

define Package/vlmcsd
	SECTION:=net
	CATEGORY:=Network
	TITLE:=vlmcsd KMS emulator
	URL:=https://github.com/tfslabs/vlmcsd
	DEPENDS:=+libpthread
endef

define Package/vlmcsd/description
	vlmcsd is a KMS emulator in C, for activating Windows/Office.
endef

define Build/Compile
	$(MAKE) -C $(PKG_BUILD_DIR) \
		CC="$(TARGET_CC)" \
		AR="$(TARGET_CROSS)ar" \
		CFLAGS="$(TARGET_CFLAGS)" \
		LDFLAGS="$(TARGET_LDFLAGS)"
endef

define Package/vlmcsd/install
	$(INSTALL_DIR) $(1)/usr/bin
	$(INSTALL_BIN) $(PKG_BUILD_DIR)/bin/vlmcsd $(1)/usr/bin/vlmcsd
	$(INSTALL_BIN) $(PKG_BUILD_DIR)/bin/vlmcs $(1)/usr/bin/vlmcs
	$(INSTALL_DIR) $(1)/etc
	$(INSTALL_BIN) $(PKG_BUILD_DIR)/config/vlmcsd.ini $(1)/etc/vlmcsd.ini
	$(INSTALL_BIN) $(PKG_BUILD_DIR)/config/vlmcsd.kmd $(1)/etc/vlmcsd.kmd
	$(INSTALL_DIR) $(1)/etc/init.d
	$(INSTALL_BIN) ./files/vlmcsd.init $(1)/etc/init.d/vlmcsd
endef

$(eval $(call BuildPackage,vlmcsd))
