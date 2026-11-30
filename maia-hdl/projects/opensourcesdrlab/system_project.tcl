source ../../adi-hdl/scripts/adi_env.tcl
source $ad_hdl_dir/projects/scripts/adi_project_xilinx.tcl
source $ad_hdl_dir/projects/scripts/adi_board.tcl

adi_project_create opensourcesdrlab 0 {} "xc7z020clg484-2"

adi_project_files opensourcesdrlab [list \
  "ADF4001_spi_drive.v" \
  "ADF4001_init.v" \
  "ADF4001_refdet.v" \
  "ADF4001_refctl.v" \
  "system_top.v" \
  "system_constr.xdc" \
  "$ad_hdl_dir/library/common/ad_iobuf.v"]

# use improved implementation strategy for best timing results
set_property strategy Performance_ExplorePostRoutePhysOpt [get_runs impl_1]

adi_project_run opensourcesdrlab
source $ad_hdl_dir/library/axi_ad9361/axi_ad9361_delay.tcl
