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
# Copyright (c) 2012, Joyent Inc.  All rights reserved.
# Copyright 2026 Edgecast Cloud LLC.
#

VER =	bash-4.3.30

include ../Makefile.defs

PATCHES =	Patches/*

#
# As pkgsrc suggests, parallel builds are unsafe.  Boo!
#
PARALLEL =

ifeq ($(TARGET_MACH),aarch64)
# What configure would find by running programs on illumos.
AUTOCONF_ENV += \
	bash_cv_job_control_missing=present \
	bash_cv_func_sigsetjmp=present \
	bash_cv_wexitstatus_offset=8 \
	bash_cv_ulimit_maxfds=yes \
	bash_cv_printf_a_format=yes \
	bash_cv_unusable_rtsigs=no \
	bash_cv_under_sys_siglist=yes \
	bash_cv_sys_named_pipes=present
endif

include ../Makefile.targ
include ../Makefile.targ.autoconf
