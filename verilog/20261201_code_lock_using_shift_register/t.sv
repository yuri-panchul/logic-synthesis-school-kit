// Clock cycle is 1 second

`timescale 100ms/10ms

module code_lock_using_shift_register
# (
    parameter               width = 2,
    parameter [width - 1:0] code  = width' (2'b01)
)
(
    input   clock,
    input   reset,
    input   in,
    output  detected
);
    logic [width - 2:0] past;
    wire  [width - 1:0] current = { past, in };
    
    always_ff @ (posedge clock)
        if (reset)
            past <= '0;
        else
            past <= current [width - 2:0];

    assign detected = (current == code);

endmodule

//----------------------------------------------------------------------------

module testbench;

    logic   clock;
    logic   reset;
    logic   in;

    //------------------------------------------------------------------------

    wire edge_detected;

    code_lock_using_shift_register # (2, 2'b01)
    edge_detector (.detected (edge_detected), .*);

    wire pulse_1_detected;

    code_lock_using_shift_register # (3, 3'b010)
    pulse_1_detector (.detected (pulse_1_detected), .*);

    wire pulse_2_detected;

    code_lock_using_shift_register # (4, 4'b0110)
    pulse_2_detector (.detected (pulse_2_detected), .*);

    wire pulse_3_detected;

    code_lock_using_shift_register # (5, 5'b01110)
    pulse_3_detector (.detected (pulse_3_detected), .*);

    wire dot_dash_detected;

    code_lock_using_shift_register # (7, 7'b0101110)
    dot_dash_detector (.detected (dot_dash_detected), .*);

    //------------------------------------------------------------------------

    initial
    begin
        clock = 1'b0;

        forever
            # 5 clock = ~ clock;
    end

    //------------------------------------------------------------------------

    initial
    begin
        reset <= 1'bx;
        repeat (2) @ (posedge clock);
        reset <= 1'b1;
        repeat (2) @ (posedge clock);
        reset <= 1'b0;
    end

    //------------------------------------------------------------------------

    initial
    begin
        `ifdef __ICARUS__
            $dumpvars;
        `endif

        in <= 1'b0;

        @ (negedge reset);

        repeat (1000)
        begin
            @ (posedge clock);
            in <= $urandom ();
        end

        $finish;
    end

endmodule
