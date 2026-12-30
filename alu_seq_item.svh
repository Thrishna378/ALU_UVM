class alu_seq_item extends uvm_sequence_item;

      rand bit [3:0] A, B;
      rand bit [2:0] sel;

      logic [3:0] actual;

      constraint valid_operation {
            sel inside {[0:5]};
      }

      constraint operation_distribution {
            sel dist {
                0 := 1,
                1 := 1,
                2 := 1,
                3 := 1,
                4 := 1,
                5 := 1
            };
      }

      constraint operand_distribution {
            A dist {
                0 := 10,
                15 := 10,
                [1:14] := 80
            };

            B dist {
                0 := 10,
                15 := 10,
                [1:14] := 80
            };
      }

      `uvm_object_utils_begin(alu_seq_item)
          `uvm_field_int(A, UVM_ALL_ON)
          `uvm_field_int(B, UVM_ALL_ON)
          `uvm_field_int(sel, UVM_ALL_ON)
          `uvm_field_int(actual, UVM_ALL_ON)
      `uvm_object_utils_end

      function new(string name = "alu_seq_item");
           super.new(name);
      endfunction

 endclass