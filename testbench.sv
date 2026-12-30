// Code your testbench here
// or browse Examples

  `include "alu_design.v"
  `include "alu_interface.sv" 
  `include "alu_sva.sv"
  `include "alu_pkg.sv"

 module alu_top;

    import uvm_pkg::*;
    import alu_pkg::*;

    alu_if intf();

    alu dut (
        .A   (intf.A),
        .B   (intf.B),
        .sel (intf.sel),
        .Y   (intf.Y)
    );

    alu_sva sva (
        .valid (intf.valid),
        .A     (intf.A),
        .B     (intf.B),
        .sel   (intf.sel),
        .Y     (intf.Y)
    );

    initial begin
        intf.A = 0;
        intf.B = 0;
        intf.sel = 0;
        intf.valid = 0;

        uvm_config_db #(virtual alu_if)::set(
            null,
            "*",
            "vif",
            intf
        );

        run_test("alu_test");
    end
   
    initial begin
      $dumpfile("alu.vcd");
      $dumpvars(0, alu_top);
    end

endmodule