# OpenSource SDRLab / PlutoSky R2 (XC7Z020-2CLG484I)
# All 83 active PL pins verified empirically against stock bitstream FASM and PlutoSky R2 schematic.

set_property BITSTREAM.GENERAL.COMPRESS TRUE [current_design]

# AD9361 LVDS interface - Bank 13 (HR bank, LVDS_25)
set_property -dict {PACKAGE_PIN AA7  IOSTANDARD LVDS_25 DIFF_TERM TRUE} [get_ports rx_clk_in_p]
set_property -dict {PACKAGE_PIN AA6  IOSTANDARD LVDS_25 DIFF_TERM TRUE} [get_ports rx_clk_in_n]
set_property -dict {PACKAGE_PIN AA9  IOSTANDARD LVDS_25 DIFF_TERM TRUE} [get_ports rx_frame_in_p]
set_property -dict {PACKAGE_PIN AA8  IOSTANDARD LVDS_25 DIFF_TERM TRUE} [get_ports rx_frame_in_n]

set_property -dict {PACKAGE_PIN AB10 IOSTANDARD LVDS_25 DIFF_TERM TRUE} [get_ports {rx_data_in_p[0]}]
set_property -dict {PACKAGE_PIN AB9  IOSTANDARD LVDS_25 DIFF_TERM TRUE} [get_ports {rx_data_in_n[0]}]
set_property -dict {PACKAGE_PIN Y11  IOSTANDARD LVDS_25 DIFF_TERM TRUE} [get_ports {rx_data_in_p[1]}]
set_property -dict {PACKAGE_PIN Y10  IOSTANDARD LVDS_25 DIFF_TERM TRUE} [get_ports {rx_data_in_n[1]}]
set_property -dict {PACKAGE_PIN AA11 IOSTANDARD LVDS_25 DIFF_TERM TRUE} [get_ports {rx_data_in_p[2]}]
set_property -dict {PACKAGE_PIN AB11 IOSTANDARD LVDS_25 DIFF_TERM TRUE} [get_ports {rx_data_in_n[2]}]
set_property -dict {PACKAGE_PIN V12  IOSTANDARD LVDS_25 DIFF_TERM TRUE} [get_ports {rx_data_in_p[3]}]
set_property -dict {PACKAGE_PIN W12  IOSTANDARD LVDS_25 DIFF_TERM TRUE} [get_ports {rx_data_in_n[3]}]
set_property -dict {PACKAGE_PIN AA12 IOSTANDARD LVDS_25 DIFF_TERM TRUE} [get_ports {rx_data_in_p[4]}]
set_property -dict {PACKAGE_PIN AB12 IOSTANDARD LVDS_25 DIFF_TERM TRUE} [get_ports {rx_data_in_n[4]}]
set_property -dict {PACKAGE_PIN W11  IOSTANDARD LVDS_25 DIFF_TERM TRUE} [get_ports {rx_data_in_p[5]}]
set_property -dict {PACKAGE_PIN W10  IOSTANDARD LVDS_25 DIFF_TERM TRUE} [get_ports {rx_data_in_n[5]}]

set_property -dict {PACKAGE_PIN Y6   IOSTANDARD LVDS_25} [get_ports tx_clk_out_p]
set_property -dict {PACKAGE_PIN Y5   IOSTANDARD LVDS_25} [get_ports tx_clk_out_n]
set_property -dict {PACKAGE_PIN Y9   IOSTANDARD LVDS_25} [get_ports tx_frame_out_p]
set_property -dict {PACKAGE_PIN Y8   IOSTANDARD LVDS_25} [get_ports tx_frame_out_n]

set_property -dict {PACKAGE_PIN Y4   IOSTANDARD LVDS_25} [get_ports {tx_data_out_p[0]}]
set_property -dict {PACKAGE_PIN AA4  IOSTANDARD LVDS_25} [get_ports {tx_data_out_n[0]}]
set_property -dict {PACKAGE_PIN AB2  IOSTANDARD LVDS_25} [get_ports {tx_data_out_p[1]}]
set_property -dict {PACKAGE_PIN AB1  IOSTANDARD LVDS_25} [get_ports {tx_data_out_n[1]}]
set_property -dict {PACKAGE_PIN W6   IOSTANDARD LVDS_25} [get_ports {tx_data_out_p[2]}]
set_property -dict {PACKAGE_PIN W5   IOSTANDARD LVDS_25} [get_ports {tx_data_out_n[2]}]
set_property -dict {PACKAGE_PIN V5   IOSTANDARD LVDS_25} [get_ports {tx_data_out_p[3]}]
set_property -dict {PACKAGE_PIN V4   IOSTANDARD LVDS_25} [get_ports {tx_data_out_n[3]}]
set_property -dict {PACKAGE_PIN T4   IOSTANDARD LVDS_25} [get_ports {tx_data_out_p[4]}]
set_property -dict {PACKAGE_PIN U4   IOSTANDARD LVDS_25} [get_ports {tx_data_out_n[4]}]
set_property -dict {PACKAGE_PIN AB5  IOSTANDARD LVDS_25} [get_ports {tx_data_out_p[5]}]
set_property -dict {PACKAGE_PIN AB4  IOSTANDARD LVDS_25} [get_ports {tx_data_out_n[5]}]

# AD9361 single-ended control & SPI0 - Banks 13 / 34
set_property -dict {PACKAGE_PIN R7   IOSTANDARD LVCMOS25} [get_ports {gpio_ctl[0]}]
set_property -dict {PACKAGE_PIN V7   IOSTANDARD LVCMOS25} [get_ports {gpio_ctl[1]}]
set_property -dict {PACKAGE_PIN W7   IOSTANDARD LVCMOS25} [get_ports {gpio_ctl[2]}]
set_property -dict {PACKAGE_PIN V9   IOSTANDARD LVCMOS25} [get_ports {gpio_ctl[3]}]

set_property -dict {PACKAGE_PIN U6   IOSTANDARD LVCMOS25} [get_ports {gpio_status[0]}]
set_property -dict {PACKAGE_PIN T6   IOSTANDARD LVCMOS25} [get_ports {gpio_status[1]}]
set_property -dict {PACKAGE_PIN AB6  IOSTANDARD LVCMOS25} [get_ports {gpio_status[2]}]
set_property -dict {PACKAGE_PIN U7   IOSTANDARD LVCMOS25} [get_ports {gpio_status[3]}]
set_property -dict {PACKAGE_PIN AB7  IOSTANDARD LVCMOS25} [get_ports {gpio_status[4]}]
set_property -dict {PACKAGE_PIN U5   IOSTANDARD LVCMOS25} [get_ports {gpio_status[5]}]
set_property -dict {PACKAGE_PIN R6   IOSTANDARD LVCMOS25} [get_ports {gpio_status[6]}]
set_property -dict {PACKAGE_PIN P16  IOSTANDARD LVCMOS25} [get_ports {gpio_status[7]}]

set_property -dict {PACKAGE_PIN T18  IOSTANDARD LVCMOS25} [get_ports gpio_en_agc]
set_property -dict {PACKAGE_PIN U11  IOSTANDARD LVCMOS25} [get_ports gpio_resetb]
set_property -dict {PACKAGE_PIN W8   IOSTANDARD LVCMOS25} [get_ports enable]
set_property -dict {PACKAGE_PIN R16  IOSTANDARD LVCMOS25} [get_ports txnrx]

set_property -dict {PACKAGE_PIN V10  IOSTANDARD LVCMOS25 PULLTYPE PULLUP} [get_ports spi_csn]
set_property -dict {PACKAGE_PIN U12  IOSTANDARD LVCMOS25} [get_ports spi_clk]
set_property -dict {PACKAGE_PIN U10  IOSTANDARD LVCMOS25} [get_ports spi_mosi]
set_property -dict {PACKAGE_PIN U9   IOSTANDARD LVCMOS25} [get_ports spi_miso]

# RTL8211F Gigabit Ethernet RGMII + MDIO - Bank 35
set_property -dict {PACKAGE_PIN B19  IOSTANDARD LVCMOS25} [get_ports RGMII_rxc]
set_property -dict {PACKAGE_PIN C18  IOSTANDARD LVCMOS25} [get_ports RGMII_rx_ctl]
set_property -dict {PACKAGE_PIN A21  IOSTANDARD LVCMOS25} [get_ports {RGMII_rd[0]}]
set_property -dict {PACKAGE_PIN A19  IOSTANDARD LVCMOS25} [get_ports {RGMII_rd[1]}]
set_property -dict {PACKAGE_PIN A18  IOSTANDARD LVCMOS25} [get_ports {RGMII_rd[2]}]
set_property -dict {PACKAGE_PIN A22  IOSTANDARD LVCMOS25} [get_ports {RGMII_rd[3]}]

set_property -dict {PACKAGE_PIN D18  IOSTANDARD LVCMOS25} [get_ports RGMII_txc]
set_property -dict {PACKAGE_PIN C17  IOSTANDARD LVCMOS25} [get_ports RGMII_tx_ctl]
set_property -dict {PACKAGE_PIN A17  IOSTANDARD LVCMOS25} [get_ports {RGMII_td[0]}]
set_property -dict {PACKAGE_PIN B17  IOSTANDARD LVCMOS25} [get_ports {RGMII_td[1]}]
set_property -dict {PACKAGE_PIN A16  IOSTANDARD LVCMOS25} [get_ports {RGMII_td[2]}]
set_property -dict {PACKAGE_PIN B16  IOSTANDARD LVCMOS25} [get_ports {RGMII_td[3]}]

set_property -dict {PACKAGE_PIN C15  IOSTANDARD LVCMOS25} [get_ports MDIO_PHY_mdc]
set_property -dict {PACKAGE_PIN B15  IOSTANDARD LVCMOS25} [get_ports MDIO_PHY_mdio_io]

# ADF4001 PLL & 40 MHz VCTCXO - Bank 33
set_property -dict {PACKAGE_PIN AB22 IOSTANDARD LVCMOS33} [get_ports pll_le]
set_property -dict {PACKAGE_PIN AB21 IOSTANDARD LVCMOS33} [get_ports pll_clk]
set_property -dict {PACKAGE_PIN AA21 IOSTANDARD LVCMOS33} [get_ports pll_mosi]
set_property -dict {PACKAGE_PIN AA22 IOSTANDARD LVCMOS33} [get_ports pll_muxout]
set_property -dict {PACKAGE_PIN Y19  IOSTANDARD LVCMOS33} [get_ports i_clk]

# Clocks
create_clock -name clk_fpga_0 -period 10.000 [get_pins "i_system_wrapper/system_i/sys_ps7/inst/PS7_i/FCLKCLK[0]"]
create_clock -name clk_fpga_1 -period  5.000 [get_pins "i_system_wrapper/system_i/sys_ps7/inst/PS7_i/FCLKCLK[1]"]
create_clock -name spi0_clk   -period 40.000 [get_pins -hier */EMIOSPI0SCLKO]

# AD9361 LVDS DATA_CLK (up to 250 MHz; 122.88 MHz in 1R1T 61.44 MSPS)
create_clock -name rx_clk     -period  4.000 [get_ports rx_clk_in_p]

# 40 MHz VCTCXO & divided 5 MHz ADF4001 SPI clock
create_clock -name clk_40m    -period 25.000 [get_ports i_clk]
create_generated_clock -name adf4001_spi_clk -source [get_ports i_clk] -divide_by 8 [get_pins adf4001_spi_clk_reg/Q]

# ADF4001 MUXOUT
create_clock -name pll_muxout -period 50.000 [get_ports pll_muxout]
set_property CLOCK_DEDICATED_ROUTE FALSE [get_nets -of_objects [get_ports pll_muxout]]
set_clock_groups -asynchronous -group [get_clocks {clk_40m adf4001_spi_clk}] -group [get_clocks pll_muxout]
set_false_path -from [get_ports pll_muxout] -to [get_cells -hier -filter {NAME =~ *i_adf4001_refctl/mux_s_reg*}]

# RGMII 125 MHz RX clock
create_clock -name rgmii_rxc  -period  8.000 [get_ports RGMII_rxc]

set_input_jitter clk_fpga_0 0.3
set_input_jitter clk_fpga_1 0.15

# axi_ad9361 async control false paths
set_false_path -from [get_pins {i_system_wrapper/system_i/axi_ad9361/inst/i_rx/i_up_adc_common/up_adc_gpio_out_int_reg[*]/C}]
set_false_path -from [get_pins {i_system_wrapper/system_i/axi_ad9361/inst/i_tx/i_up_dac_common/up_dac_gpio_out_int_reg[*]/C}]
