module FloatingPointAdder(
    input clk,
    input rst_n,
    input [31:0] A,
    input [31:0] B,
    output reg [31:0] Out
);

    // 宣告暫存變數
    reg [22:0] MA, MB;
    reg [7:0]  EA, EB;

    wire [7:0] Modulo_wire;
    wire       Borrow_wire;

    wire [23:0] mux1out_wire, mux2out_wire;
    wire [23:0] outshift_wire;
    wire [4:0]  shiftdiff_wire;

    wire [23:0] adderout_wire;
    wire        cout_wire;

    wire [7:0] maxexp_wire, expfinal_wire;
    wire [23:0] finalM_wire;
    wire [4:0]  select_wire;

    // 模組例化
    Sub_Result subtract(EA, EB, Modulo_wire, Borrow_wire);
    Mux24 rightshiftertop(MB, MA, Borrow_wire, mux1out_wire);
    Mux24 addertop(MA, MB, Borrow_wire, mux2out_wire);
    BarrelShifter rightshift(mux1out_wire, outshift_wire, shiftdiff_wire);
    inexact_mantissa_24bit A1(mux2out_wire, outshift_wire, adderout_wire, cout_wire);
    Mux_8 expmax(EA, EB, Borrow_wire, maxexp_wire);
    ControlledIncrementor finexp(cout_wire, maxexp_wire, expfinal_wire);
    BarrelShifter finalshifter(adderout_wire, finalM_wire, select_wire);

    // 時序邏輯
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            Out <= 32'b0;
        end else begin
            // Mantissa & Exponent
            MA <= A[22:0];
            MB <= B[22:0];
            EA <= A[30:23];
            EB <= B[30:23];

            // 計算 shifter 差值與控制訊號
            // 注意：wire -> reg
            // wire → reg (暫存) 必要時也可以新增 pipeline stage
            Out[31]    <= 1'b0;
            Out[30:23] <= expfinal_wire;
            Out[22:0]  <= finalM_wire[22:0];
        end
    end

    assign shiftdiff_wire = Modulo_wire[4:0];
    assign select_wire = {4'b0000, cout_wire};

endmodule