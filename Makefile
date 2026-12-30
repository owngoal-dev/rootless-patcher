ifeq ($(TARGET_OS), macos)

TARGET := macosx:clang:11.3:11.0

else ifeq ($(TARGET_OS), ios)

TARGET := iphone:clang:latest:15.0
ARCHS = arm64

else

$(error TARGET_OS is not defined. Please specify either "ios" or "macos")

endif

include $(THEOS)/makefiles/common.mk

TOOL_NAME = rootless-patcher

rootless-patcher_FILES = $(wildcard *.m */*.m */*.c)
rootless-patcher_CFLAGS = -fobjc-arc

ifeq ($(THEOS_PACKAGE_SCHEME),roothide)
rootless-patcher_CFLAGS += -DTHEOS_PACKAGE_SCHEME_ROOTHIDE=1
rootless-patcher_LDFLAGS += -lroothide
else ifeq ($(THEOS_PACKAGE_SCHEME),rootless)
rootless-patcher_CFLAGS += -DTHEOS_PACKAGE_SCHEME_ROOTLESS=1
endif

ifeq ($(TARGET_OS), ios)
rootless-patcher_CODESIGN_FLAGS = -Sentitlements.plist
endif

rootless-patcher_INSTALL_PATH = /usr/local/bin

include $(THEOS_MAKE_PATH)/tool.mk

before-package::
	@if [ -n "$(THEOS_PACKAGE_INSTALL_PREFIX)" ]; then \
		for script in postinst postrm; do \
			if [ -f "$(THEOS_STAGING_DIR)/DEBIAN/$$script" ]; then \
				sed -i.bak \
					-e '1s|^#!/bin/sh|#!$(THEOS_PACKAGE_INSTALL_PREFIX)/bin/sh|' \
					-e 's|BIN_PATH="/usr/local/bin/rootless-patcher"|BIN_PATH="$(THEOS_PACKAGE_INSTALL_PREFIX)/usr/local/bin/rootless-patcher"|' \
					"$(THEOS_STAGING_DIR)/DEBIAN/$$script" && \
				rm -f "$(THEOS_STAGING_DIR)/DEBIAN/$$script.bak" && \
				chmod 0755 "$(THEOS_STAGING_DIR)/DEBIAN/$$script"; \
			fi; \
		done; \
	fi
