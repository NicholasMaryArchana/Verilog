read_libs /home/install/FOUNDRY/digital/90nm/dig/lib/slow.lib
read_hdl trafic.v
elaborate
read_sdc constraints_trafic.sdc
syn_generic
gui_show
syn_map
syn_opt
write_hdl > trafic_netlist.v
write_sdc > trafic_tool.sdc
