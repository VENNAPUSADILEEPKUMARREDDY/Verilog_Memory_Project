vlog test.v
vsim tb +test_name=1wr_1rd
#vsim tb +test_name=5wr_5rd
#vsim tb +test_name=bd_wr_bd_rd
#vsim tb +test_name=bd_wr_fd_rd
#vsim tb +test_name=1st_quator
#vsim tb +test_name=2nd_quator
#vsim tb +test_name=4th_quator
#vsim tb +test_name=consective
add wave -r sim:/tb/dut/*
run -all
