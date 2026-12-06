set part_num "xc7s50csga324-1"
set top_module "top_adder"
set output_dir "./build"

file mkdir $output_dir

read_verilog [glob ./src/*.v]
read_xdc ./constraints/spartan7_adder.xdc

synth_design -top $top_module -part $part_num
write_checkpoint -force $output_dir/post_synth.dcp
report_utilization -file $output_dir/utilization_synth.rpt

opt_design
place_design
route_design
write_checkpoint -force $output_dir/post_route.dcp
report_timing_summary -file $output_dir/timing_summary.rpt
report_utilization -file $output_dir/utilization_route.rpt

write_bitstream -force $output_dir/$top_module.bit

puts "BUILD COMPLETE: Bitstream written to $output_dir/$top_module.bit"
