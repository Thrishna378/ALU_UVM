module alu_sva (
    input logic valid,
    input logic [3:0] A, B,
    input logic [2:0] sel,
    input logic [3:0] Y
);

    a_add: assert property (@(posedge valid)
        (sel == 0) |-> (Y === (A + B)))
        else $error("ALU ADD assertion failed");

    a_sub: assert property (@(posedge valid)
        (sel == 1) |-> (Y === (A - B)))
        else $error("ALU SUB assertion failed");

    a_and: assert property (@(posedge valid)
        (sel == 2) |-> (Y === (A & B)))
        else $error("ALU AND assertion failed");

    a_or: assert property (@(posedge valid)
        (sel == 3) |-> (Y === (A | B)))
        else $error("ALU OR assertion failed");

    a_xor: assert property (@(posedge valid)
        (sel == 4) |-> (Y === (A ^ B)))
        else $error("ALU XOR assertion failed");

    a_not: assert property (@(posedge valid)
        (sel == 5) |-> (Y === (~A)))
        else $error("ALU NOT assertion failed");

    c_each_operation: cover property (@(posedge valid)
        sel inside {[0:5]});

endmodule