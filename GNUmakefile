# Copyright (C) 2026 Joseph Maloney
# SPDX-License-Identifier: BSD-2-Clause
#
# WebKit.framework for GNUstep, built against an installed webkit-engine SDK
# (gmake install in webkit-engine puts it in a domain). With GNUstep.sh
# sourced:
#
#   gmake
#   gmake install                     # LOCAL, or GNUSTEP_INSTALLATION_DOMAIN=...
#
# The engine is found through pkg-config in the domains' Libraries/pkgconfig
# (or PKG_CONFIG_PATH): its .pc files bring the engine's own GLib and libsoup
# and a RUNPATH to them.

include $(GNUSTEP_MAKEFILES)/common.make

FRAMEWORK_NAME = WebKit
WebKit_CURRENT_VERSION_NAME = 0
WebKit_OBJC_FILES = \
	Sources/GSWebRunLoop.m \
	Sources/WebBackForwardList.m \
	Sources/WebDataSource.m \
	Sources/WebDownload.m \
	Sources/WebFrame.m \
	Sources/WebPreferences.m \
	Sources/WebView.m
WebKit_HEADER_FILES_DIR = Sources
WebKit_HEADER_FILES = \
	WebKit.h \
	WebView.h \
	WebBackForwardList.h \
	WebDataSource.h \
	WebDownload.h \
	WebFrame.h \
	WebPreferences.h

# WebView's API takes blocks, as Apple's does: clang only (GNUstep built
# with clang and libobjc2, as on FreeBSD, NextBSD and Gershwin; Debian's
# GNUstep packages use GCC).
ifeq ($(findstring clang,$(shell $(CC) --version 2>/dev/null | head -1)),)
$(error WebKit.framework needs clang (Objective-C blocks), and this GNUstep compiles with $(CC))
endif

# The engine's .pc files, in every domain's Libraries and PKG_CONFIG_PATH.
ENGINE_PC = wpe-webkit-2.0 wpe-platform-2.0 wpe-platform-headless-2.0
ENGINE_PKG_CONFIG_PATH := $(subst $(eval) ,:,$(foreach d,USER LOCAL NETWORK SYSTEM,$(shell gnustep-config --variable=GNUSTEP_$(d)_LIBRARIES)/pkgconfig))$(if $(PKG_CONFIG_PATH),:$(PKG_CONFIG_PATH))
ENGINE_CFLAGS := $(shell PKG_CONFIG_PATH='$(ENGINE_PKG_CONFIG_PATH)' pkg-config --cflags $(ENGINE_PC))
ENGINE_LIBS := $(shell PKG_CONFIG_PATH='$(ENGINE_PKG_CONFIG_PATH)' pkg-config --libs $(ENGINE_PC))
# The engine's own folder too, ahead of any other libWPEWebKit on the
# library path (a system one in another domain, say).
ENGINE_LIBDIR := $(shell PKG_CONFIG_PATH='$(ENGINE_PKG_CONFIG_PATH)' pkg-config --variable=libdir wpe-webkit-2.0)
ENGINE_PC_FILE := $(firstword $(wildcard $(addsuffix /wpe-webkit-2.0.pc,$(subst :, ,$(ENGINE_PKG_CONFIG_PATH)))))
ifeq ($(ENGINE_PC_FILE),)
$(error no webkit-engine SDK found: install one into a GNUstep domain (webkit-engine: gmake install), or set PKG_CONFIG_PATH)
endif
ifeq ($(ENGINE_LIBS),)
$(error the webkit-engine SDK ($(ENGINE_PC_FILE)) needs what pkg-config reports above (xkbcommon's headers, for one: libxkbcommon-dev or libxkbcommon))
endif

WebKit_OBJCFLAGS += $(ENGINE_CFLAGS)
WebKit_LIBRARIES_DEPEND_UPON += -Wl,-rpath,$(ENGINE_LIBDIR) $(ENGINE_LIBS) $(GUI_LIBS) $(FND_LIBS) $(OBJC_LIBS) $(SYSTEM_LIBS)

include $(GNUSTEP_MAKEFILES)/framework.make
