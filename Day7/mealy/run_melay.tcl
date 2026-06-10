read_libs /home/install/FOUNDRY/digital/90nm/dig/lib/slow.lib
read_hdl melay.v
elaborate
read_sdc constraints_melay.sdc
syn_generic
gui_show
syn_map
syn_opt
write_hdl > melay_netlist.v
write_sdc > melay_tool.sdc
