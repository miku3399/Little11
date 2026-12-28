TARGET := iphone:clang:latest:15.0
THEOS_PACKAGE_SCHEME = rootless
ARCHS = arm64 arm64e

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = iPad9SpringBoard iPad9UIKit

iPad9SpringBoard_FILES = TweakSpring.xm
iPad9SpringBoard_CFLAGS = -fobjc-arc

iPad9UIKit_FILES = TweakUI.xm
iPad9UIKit_CFLAGS = -fobjc-arc

BUNDLE_NAME = iPad9RoundPrefs
iPad9RoundPrefs_FILES = Preferences/iPad9RoundRootListController.m
iPad9RoundPrefs_INSTALL_PATH = /Library/PreferenceBundles
iPad9RoundPrefs_PRIVATE_FRAMEWORKS = Preferences
iPad9RoundPrefs_RESOURCE_DIRS = Preferences/Resources
iPad9RoundPrefs_CFLAGS = -fobjc-arc

include $(THEOS_MAKE_PATH)/tweak.mk
include $(THEOS_MAKE_PATH)/bundle.mk

internal-stage::
	$(ECHO_NOTHING)mkdir -p $(THEOS_STAGING_DIR)/Library/PreferenceLoader/Preferences$(ECHO_END)
	$(ECHO_NOTHING)cp Preferences/entry.plist $(THEOS_STAGING_DIR)/Library/PreferenceLoader/Preferences/iPad9RoundPrefs.plist$(ECHO_END)
