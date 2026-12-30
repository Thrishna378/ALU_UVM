class alu_test extends uvm_test;

        `uvm_component_utils(alu_test)

        alu_env env;

        function new(string name, uvm_component parent);
            super.new(name, parent);
        endfunction

        function void build_phase(uvm_phase phase);
          super.build_phase(phase);

            env = alu_env::type_id::create("env", this);
        endfunction

        task run_phase(uvm_phase phase);
            alu_sequence seq;

            phase.raise_objection(this);
            `uvm_info("TEST", "ALU TEST STARTED", UVM_NONE)

            seq = alu_sequence::type_id::create("seq");

            seq.start(env.agent.seqr);

            // Allow the final monitor and scoreboard
            // transaction to complete before ending test
            wait (env.scb.pass_count + env.scb.fail_count == 10);

            `uvm_info("TEST", "ALU TEST COMPLETED", UVM_NONE)
            phase.drop_objection(this);
        endtask

    endclass
