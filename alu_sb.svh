class alu_scoreboard extends uvm_scoreboard;

        `uvm_component_utils(alu_scoreboard)

        uvm_analysis_imp #(alu_seq_item, alu_scoreboard) analysis_export;

        int unsigned pass_count = 0;
        int unsigned fail_count = 0;

        function new(string name, uvm_component parent);
            super.new(name, parent);

            analysis_export = new("analysis_export", this);
        endfunction

        function logic [3:0] calculate(
            logic [3:0] A,
            logic [3:0] B,
            logic [2:0] sel
        );

            case (sel)
                0: return A + B;
                1: return A - B;
                2: return A & B;
                3: return A | B;
                4: return A ^ B;
                5: return ~A;

                default: return 4'b0000;
            endcase

        endfunction

        function void write(alu_seq_item tr);
            logic [3:0] expected;

            expected = calculate(tr.A, tr.B, tr.sel);

            if (tr.actual === expected) begin
                pass_count++;
                `uvm_info("SCOREBOARD",
                    $sformatf(
                        "PASS: A=%0d B=%0d SEL=%0d ACTUAL=%0d EXPECTED=%0d",
                        tr.A, tr.B, tr.sel, tr.actual, expected
                    ),
                    UVM_MEDIUM)
            end
            else begin
                fail_count++;
                `uvm_error("SCOREBOARD",
                    $sformatf(
                        "FAIL: A=%0d B=%0d SEL=%0d ACTUAL=%b EXPECTED=%b",
                        tr.A, tr.B, tr.sel, tr.actual, expected
                    ))
            end
        endfunction

        function void report_phase(uvm_phase phase);
               `uvm_info("RESULT",
               $sformatf(
                    "PASS=%0d FAIL=%0d TOTAL=%0d",
                    pass_count,
                    fail_count,
                    pass_count + fail_count
               ),UVM_NONE)
          
        endfunction

    endclass