TARGET := iphone:clang:latest:15.0
THEOS_PACKAGE_SCHEME = rootless
ARCHS = arm64 arm64e

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = iPad9SpringBoard iPad9UIKit

iPad9SpringBoard_FILES = TweakSpring.xm
iPad9SpringBoard_CFLAGS = -fobjc-arc

iPad9UIKit_FILES = TweakUI.xm
iPad9UIKit_CFLAGS = -fobjc-arc

include $(THEOS_MAKE_PATH)/tweak.mk
