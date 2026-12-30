class alu_driver extends uvm_driver #(alu_seq_item);

        `uvm_component_utils(alu_driver)

        virtual alu_if vif;

        function new(string name, uvm_component parent);
           super.new(name, parent);
        endfunction

        function void build_phase(uvm_phase phase);
          super.build_phase(phase);
          
            if (!uvm_config_db #(virtual alu_if)::get(this, "", "vif", vif))
                `uvm_fatal("DRV", "Virtual interface not found")

        endfunction

        task run_phase(uvm_phase phase);
            alu_seq_item req;

            vif.valid = 0;

            forever begin
                seq_item_port.get_next_item(req);

                vif.A   = req.A;
                vif.B   = req.B;
                vif.sel = req.sel;

                #1;
                vif.valid = 1;

                #1;
                vif.valid = 0;

                `uvm_info("DRIVER",
                    $sformatf("A=%0d B=%0d SEL=%0d",
                    req.A, req.B, req.sel),
                    UVM_MEDIUM)

                seq_item_port.item_done();

                #1;
            end
        endtask

 endclass
