class mult_transaction extends uvm_sequence_item;

    rand logic [15:0] op_a;
    rand logic [15:0] op_b;
    logic [31:0] multi_out;

    `uvm_object_utils_begin(mult_transaction)
        `uvm_field_int(op_a,      UVM_ALL_ON)
        `uvm_field_int(op_b,      UVM_ALL_ON)
        `uvm_field_int(multi_out, UVM_ALL_ON)
    `uvm_object_utils_end

    function new(string name = "mult_transaction");
        super.new(name);
    endfunction

    
    constraint c_boundary {
        op_a dist {0 :/ 5, 16'hFFFF :/ 5, [1:16'hFFFE] :/ 90};
        op_b dist {0 :/ 5, 16'hFFFF :/ 5, [1:16'hFFFE] :/ 90};
    }

endclass