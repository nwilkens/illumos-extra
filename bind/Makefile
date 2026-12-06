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
# Copyright (c) 2015 Joyent, Inc.  All rights reserved.
# Copyright 2026 Edgecast Cloud LLC.
#

VER =	bind-9.10.1-P1

include ../Makefile.defs

AUTOCONF_OPTS += \
	--with-libxml2=no \
	--with-libjson=no \
	--without-openssl

# configure looks for the Kerberos headers in the build machine's /usr.
ifeq ($(TARGET_MACH),aarch64)
AUTOCONF_OPTS += --with-gssapi=$(DESTDIR)/usr --with-randomdev=/dev/random
# A test library is linked with "ld" from PATH.
AUTOCONF_ENV += LD="$(CROSS_LD)"
PATH :=		$(dir $(CROSS_LD)):$(PATH)
endif

CFLAGS +=	-g $(CPPFLAGS)
PARALLEL =

PATCHES += Patches/*

AUTOCONF_ENV += \
	INSTALL="/usr/ucb/install -c" \

OVERRIDES += \
	INSTALL="/usr/ucb/install -c"

include ../Makefile.targ

all: all_autoconf

install: all
	DESTDIR=$(DESTDIR) VERS=$(VER.32) /bin/bash ./install-joyent
# configure turns the proto's -L for gssapi into a run path; x86 has /usr/lib
# there.
ifeq ($(TARGET_MACH),aarch64)
	for f in dig host nslookup; do \
	    /usr/bin/elfedit -e 'dyn:runpath /usr/lib' \
	    $(DESTDIR)/usr/sbin/$$f || exit 1; \
	    done
endif
