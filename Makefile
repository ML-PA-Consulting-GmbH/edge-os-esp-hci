# SPDX-License-Identifier: GPL-2.0-only
#
# Standalone build:  make KERNEL_DIR=<configured kernel tree> [O=<kernel build dir>]
# Install:           make KERNEL_DIR=... modules_install [INSTALL_MOD_PATH=...]
# Kernel-tree builds use Kbuild directly: make -C <kernel> M=$(pwd)

KERNEL_DIR ?= /lib/modules/$(shell uname -r)/build

all modules:
	$(MAKE) -C $(KERNEL_DIR) M=$(CURDIR) modules

modules_install:
	$(MAKE) -C $(KERNEL_DIR) M=$(CURDIR) modules_install

clean:
	$(MAKE) -C $(KERNEL_DIR) M=$(CURDIR) clean

.PHONY: all modules modules_install clean
