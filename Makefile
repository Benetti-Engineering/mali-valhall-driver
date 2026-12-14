# SPDX-License-Identifier: GPL-2.0

KDIR ?= /lib/modules/$(shell uname -r)/build

DRV := $(CURDIR)/drivers/gpu/arm/valhall

all: modules

modules:
	$(MAKE) -C $(KDIR) M=$(DRV) modules

modules_install:
	$(MAKE) -C $(KDIR) M=$(DRV) modules_install

clean:
	$(MAKE) -C $(KDIR) M=$(DRV) clean

.PHONY: all modules modules_install clean
