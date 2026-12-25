ARCHS = arm64 arm64e
TARGET = iphone:clang:latest:13.0
INSTALL_TARGET_PROCESSES = 3105

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = SeerChannelRedirect
SeerChannelRedirect_FILES = Tweak.xm
SeerChannelRedirect_CFLAGS = -fobjc-arc

include $(THEOS_MAKE_PATH)/tweak.mk
