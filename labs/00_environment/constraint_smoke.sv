`timescale 1ns/1ps

class sample_item;
    rand bit [3:0] value;
    constraint legal_c { value inside {[3:9]}; }
endclass

module tb_constraint;
    sample_item item;
    int checked;

    initial begin
        item = new();
        checked = 0;

        repeat (32) begin
            if (!item.randomize())
                $fatal(1, "SAT_FAILED: expected a legal solution");
            if (item.value < 3 || item.value > 9)
                $fatal(1, "OUT_OF_RANGE: value=%0d", item.value);
            checked++;
        end
        $display("QUAL_RANDOM_SAT_PASS checked=%0d", checked);

        if (item.randomize() with { value > 9; })
            $fatal(1, "UNSAT_FAILED: conflicting constraints accepted");
        $display("QUAL_RANDOM_UNSAT_PASS returned=0");
        $finish;
    end
endmodule

/*

& {
    xvlog -sv constraint_smoke.sv -log constraint_compile.log
    if ($LASTEXITCODE -ne 0) { throw 'Compile failed' }
    xelab -timescale '1ns/1ps' work.tb_constraint -s constraint_smoke -log constraint_elaborate.log
    if ($LASTEXITCODE -ne 0) { throw 'Elaboration failed' }
    xsim constraint_smoke -R -onerror quit -sv_seed 101 -log constraint_run.log
    Select-String -Path constraint_run.log -Pattern 'QUAL_RANDOM|SAT_FAILED|OUT_OF_RANGE'
}

    .\scripts\run-xsim.ps1 -Source 'labs/00_environment/constraint_smoke.sv' -Top work.tb_constraint
*/

