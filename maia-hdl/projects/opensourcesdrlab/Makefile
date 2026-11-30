####################################################################################
## Copyright (c) 2018 - 2021 Analog Devices, Inc.
### SPDX short identifier: BSD-1-Clause
####################################################################################

PROJECT_NAME := opensourcesdrlab

M_DEPS += ADF4001_spi_drive.v
M_DEPS += ADF4001_init.v
M_DEPS += ADF4001_refdet.v
M_DEPS += ADF4001_refctl.v
M_DEPS += ../../adi-hdl/library/common/ad_iobuf.v
M_DEPS += ../../adi-hdl/library/axi_ad9361/axi_ad9361_delay.tcl
M_DEPS += ip_cores

LIB_DEPS += axi_ad9361
LIB_DEPS += xilinx/util_clkdiv
LIB_DEPS += util_wfifo

include ../../adi-hdl/projects/scripts/project-xilinx.mk

ip_cores:
	[ -f ../../ip/maia-sdr/default/component.xml ] || $(MAKE) -C ../../ip

.PHONY: ip_cores
