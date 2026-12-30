class alu_monitor extends uvm_monitor;

        `uvm_component_utils(alu_monitor)

        virtual alu_if vif;

        uvm_analysis_port #(alu_seq_item) ap;

        int unsigned sample_count = 0;

        covergroup alu_cg with function sample(
            bit [3:0] A,
            bit [3:0] B,
            bit [2:0] sel
        );

            option.per_instance = 1;

            cp_operation: coverpoint sel {
                bins ADD = {0};
                bins SUB = {1};
                bins AND_OP = {2};
                bins OR_OP = {3};
                bins XOR_OP = {4};
                bins NOT_OP = {5};
            }

            cp_A: coverpoint A {
                bins zero = {0};
                bins maximum = {15};
                bins middle = {[1:14]};
            }

            cp_B: coverpoint B {
                bins zero = {0};
                bins maximum = {15};
                bins middle = {[1:14]};
            }

            operation_A_cross: cross cp_operation, cp_A;
            operation_B_cross: cross cp_operation, cp_B;

        endgroup

        function new(string name, uvm_component parent);
            super.new(name, parent);

            ap = new("ap", this);
            alu_cg = new();
        endfunction
  
        function void build_phase(uvm_phase phase);
           super.build_phase(phase);

          if (!uvm_config_db #(virtual alu_if)::get(this, "", "vif", vif))                    `uvm_fatal("MON", "Virtual interface not found")
        endfunction

        task run_phase(uvm_phase phase);
            alu_seq_item tr;

            forever begin
                @(posedge vif.valid);

                tr = alu_seq_item::type_id::create("tr");

                tr.A      = vif.A;
                tr.B      = vif.B;
                tr.sel    = vif.sel;
                tr.actual = vif.Y;

                alu_cg.sample(vif.A, vif.B, vif.sel);

                sample_count++;

                `uvm_info("MONITOR",
                    $sformatf(
                        "A=%0d B=%0d SEL=%0d Y=%0d",
                        tr.A, tr.B, tr.sel, tr.actual),
                        UVM_MEDIUM)

                ap.write(tr);
            end
        endtask

        function void report_phase(uvm_phase phase);
            `uvm_info("COVERAGE",
                $sformatf(
                    "ALU Functional Coverage = %0.2f%%",
                    alu_cg.get_coverage()), UVM_NONE)
        endfunction

endclass
