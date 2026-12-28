`timescale 1ns/1ps
module tb_digital_controller;
    reg reset, enable, input_a, input_b;
    wire out;
    integer fd, n, r, en, a, b, exp, pass, fail, rejected;
    reg [8*128-1:0] line;
    reg [8*8-1:0] id;

    digital_controller dut (.reset(reset), .enable(enable),
        .input_a(input_a), .input_b(input_b), .out(out));

    task run_file(input [8*64-1:0] name);
        begin
            fd = $fopen(name, "r");
            if (fd == 0) begin $display("ERROR: cannot open %0s", name); $finish; end
            n = $fgets(line, fd);                       // skip header
            while ($fgets(line, fd) != 0) begin
                n = $sscanf(line, "%3s,%d,%d,%d,%d,%d", id, r, en, a, b, exp);
                if (n != 6) begin
                    rejected = rejected + 1;
                    $display("REJECT missing field : %0s", line);
                end else if (r<0||r>1||en<0||en>1||a<0||a>1||b<0||b>1||exp<0||exp>1) begin
                    rejected = rejected + 1;
                    $display("REJECT not 0/1       : %0s", line);
                end else begin
                    reset = r; enable = en; input_a = a; input_b = b;
                    #10;
                    if (out === exp[0]) pass = pass + 1; else fail = fail + 1;
                    $display("%0s reset=%b en=%b a=%b b=%b expected=%0d observed=%b %s",
                        id, reset, enable, input_a, input_b, exp, out,
                        (out === exp[0]) ? "PASS" : "FAIL");
                end
            end
            $fclose(fd);
        end
    endtask

    initial begin
        $dumpfile("results/wave.vcd");
        $dumpvars(0, tb_digital_controller);
        pass = 0; fail = 0; rejected = 0;
        run_file("data/practice-data.csv");
        run_file("data/invalid-cases.csv");
        $display("SUMMARY pass=%0d fail=%0d rejected=%0d", pass, fail, rejected);
        $finish;
    end
endmodule
