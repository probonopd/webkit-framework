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
#
# With DESTDIR (a package build, or Software.app installing the engine and
# then this into a staging folder before copying both into place), an engine
# installed into DESTDIR comes first. Its .pc files name the folders it will
# have once in place, so -I and -L folders that are in DESTDIR are taken
# from there; the RUNPATH stays the real folder.
ENGINE_PC = wpe-webkit-2.0 wpe-platform-2.0 wpe-platform-headless-2.0
ENGINE_DOMAINS = USER LOCAL NETWORK SYSTEM
#
# ENGINE_ARCH_DIR=<dir> (opt-in, unset by default): an engine installed with
# webkit-engine's SDK_ARCH_DIR=<dir>, in the domains' Libraries/<dir>, is
# looked for first. NextBSD's Software.app sets both for its universal
# installs (an engine per architecture in one domain).
ENGINE_PLAIN_LIBS := $(foreach d,$(ENGINE_DOMAINS),$(shell gnustep-config --variable=GNUSTEP_$(d)_LIBRARIES))
ENGINE_PLAIN_HEADERS := $(foreach d,$(ENGINE_DOMAINS),$(shell gnustep-config --variable=GNUSTEP_$(d)_HEADERS))
ENGINE_DOMAIN_LIBS := $(if $(ENGINE_ARCH_DIR),$(addsuffix /$(ENGINE_ARCH_DIR),$(ENGINE_PLAIN_LIBS))) $(ENGINE_PLAIN_LIBS)
ENGINE_DOMAIN_HEADERS := $(if $(ENGINE_ARCH_DIR),$(addsuffix /$(ENGINE_ARCH_DIR),$(ENGINE_PLAIN_HEADERS))) $(ENGINE_PLAIN_HEADERS)
ENGINE_PKG_CONFIG_PATH := $(subst $(eval) ,:,$(strip $(if $(DESTDIR),$(addprefix $(DESTDIR),$(addsuffix /pkgconfig,$(ENGINE_DOMAIN_LIBS)))) $(addsuffix /pkgconfig,$(ENGINE_DOMAIN_LIBS))))$(if $(PKG_CONFIG_PATH),:$(PKG_CONFIG_PATH))
ENGINE_STAGED = $(if $(DESTDIR),$(foreach f,$(ENGINE_DOMAIN_LIBS) $(ENGINE_DOMAIN_HEADERS),$(if $(wildcard $(DESTDIR)$(f)),-e 's|\([-][IL]\)$(f)|\1$(DESTDIR)$(f)|g')))
ENGINE_FIX_PATHS = $(if $(strip $(ENGINE_STAGED)),| sed $(ENGINE_STAGED))
ENGINE_CFLAGS := $(shell PKG_CONFIG_PATH='$(ENGINE_PKG_CONFIG_PATH)' pkg-config --cflags $(ENGINE_PC) $(ENGINE_FIX_PATHS))
ENGINE_LIBS := $(shell PKG_CONFIG_PATH='$(ENGINE_PKG_CONFIG_PATH)' pkg-config --libs $(ENGINE_PC) $(ENGINE_FIX_PATHS))
# The engine's own folder too, ahead of any other libWPEWebKit on the
# library path (a system one in another domain, say).
ENGINE_LIBDIR := $(shell PKG_CONFIG_PATH='$(ENGINE_PKG_CONFIG_PATH)' pkg-config --variable=libdir wpe-webkit-2.0)
ENGINE_PC_FILE := $(firstword $(wildcard $(addsuffix /wpe-webkit-2.0.pc,$(subst :, ,$(ENGINE_PKG_CONFIG_PATH)))))
# Cleaning needs no engine.
# (gnustep-make runs itself again for a clean, with goals such as
# WebKit.clean.framework.variables.)
ENGINE_NEEDED := $(strip $(foreach g,$(if $(MAKECMDGOALS),$(MAKECMDGOALS),all),$(if $(findstring clean,$(g)),,$(g))))
ifneq ($(ENGINE_NEEDED),)
ifeq ($(ENGINE_PC_FILE),)
$(error no webkit-engine SDK found: install one into a GNUstep domain (webkit-engine: gmake install), or set PKG_CONFIG_PATH)
endif
ifeq ($(ENGINE_LIBS),)
$(error the webkit-engine SDK ($(ENGINE_PC_FILE)) needs what pkg-config reports above (xkbcommon's headers, for one: libxkbcommon-dev or libxkbcommon))
endif
endif

WebKit_OBJCFLAGS += $(ENGINE_CFLAGS)
WebKit_LIBRARIES_DEPEND_UPON += -Wl,-rpath,$(ENGINE_LIBDIR) $(ENGINE_LIBS) $(GUI_LIBS) $(FND_LIBS) $(OBJC_LIBS) $(SYSTEM_LIBS)

include $(GNUSTEP_MAKEFILES)/framework.make
