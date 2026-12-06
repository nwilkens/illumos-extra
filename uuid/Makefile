#
# CDDL HEADER START
#
# The contents of this file are subject to the terms of the
# Common Development and Distribution License, Version 1.0 only
# (the "License").  You may not use this file except in compliance
# with the License.
#
# You can obtain a copy of the license at COPYING
# See the License for the specific language governing permissions
# and limitations under the License.
#
# When distributing Covered Code, include this CDDL HEADER in each
# file and include the License file at COPYING.
# If applicable, add the following below this CDDL HEADER, with the
# fields enclosed by brackets "[]" replaced with your own identifying
# information: Portions Copyright [yyyy] [name of copyright owner]
#
# CDDL HEADER END
#
# Copyright (c) 2012, Joyent, Inc.  All rights reserved.
# Copyright 2026 Edgecast Cloud LLC.
#

VER =	uuid-1.6.2

include ../Makefile.defs

AUTOCONF_OUT =	config.h
AUTOCONF_OPTS += \
	--disable-shared

ifeq ($(TARGET_MACH),aarch64)
AUTOCONF_ENV +=	ac_cv_va_copy=C99
endif

all: all_autoconf

install: all
	mkdir -p $(DESTDIR)/usr/bin $(DESTDIR)/usr/share/man/man1
	ginstall -m 0555 $(VER.32)/uuid $(DESTDIR)/usr/bin
	ginstall -m 0444 $(VER.32)/uuid.1 $(DESTDIR)/usr/share/man/man1

include ../Makefile.targ
