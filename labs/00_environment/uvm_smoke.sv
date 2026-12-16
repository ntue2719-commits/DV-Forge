`timescale 1ns/1ps

import uvm_pkg::*;
`include "uvm_macros.svh"

class smoke_item extends uvm_object;
    `uvm_object_utils(smoke_item)
    int value;

    function new(string name = "smoke_item");
        super.new(name);
    endfunction
endclass

class smoke_test extends uvm_test;
    `uvm_component_utils(smoke_test)
    smoke_item item;
    int checked_count = 0;

    function new(string name = "smoke_test", uvm_component parent = null);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        item = smoke_item::type_id::create("item");
        if (item == null)
            `uvm_fatal("FACTORY", "Factory did not create smoke_item")
    endfunction

    task run_phase(uvm_phase phase);
        phase.raise_objection(this);
        item.value = $test$plusargs("NEGATIVE") ? 41 : 42;
        #10;
        if (item.value != 42)
            `uvm_fatal("CHECK", "Expected 42, got a different value")
        checked_count++;
        phase.drop_objection(this);
    endtask

    function void check_phase(uvm_phase phase);
        super.check_phase(phase);
        if (checked_count != 1)
            `uvm_fatal("COUNT", "Expected exactly one completed check")
        $display("QUAL_UVM_PASS checked=1");
    endfunction
endclass

module tb;
    initial run_test("smoke_test");
    initial begin
        #1000;
        $fatal(1, "QUAL_TIMEOUT");
    end
endmodule



/*
& {
    xelab -L uvm -timescale '1ns/1ps' work.tb -s uvm_smoke -log elaborate_timescale.log
    if ($LASTEXITCODE -ne 0) { throw 'Elaboration failed: xem elaborate_timescale.log' }

    xsim uvm_smoke -R -onerror quit -sv_seed 101 -log positive.log
    "Positive exit: $LASTEXITCODE"
    xsim uvm_smoke -R -onerror quit -sv_seed 101 -testplusarg NEGATIVE -log negative.log
    "Negative exit: $LASTEXITCODE"

    Select-String -Path positive.log,negative.log -Pattern 'QUAL_UVM_PASS|QUAL_TIMEOUT|UVM_ERROR|UVM_FATAL|\[CHECK\]'
}

.\scripts\run-xsim.ps1 -Source 'labs/00_environment/uvm_smoke.sv' -Top work.tb -Uvm

*/