module FloatingPointAdder_SequentialInput(
    input clk,
    input rst_n,
    input A_bit,                // A 的 bit-by-bit 輸入
    input B_bit,                // B 的 bit-by-bit 輸入
    output reg [30:0] Out       // 結果輸出
);

    reg [5:0] bit_counter;
    reg [31:0] A_reg, B_reg;
    reg trigger_add;
    reg [31:0] internal_A, internal_B;

    // 累積輸入資料
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            bit_counter <= 0;
            A_reg <= 32'b0;
            B_reg <= 32'b0;
            trigger_add <= 0;
        end else begin
            if (bit_counter < 32) begin
                A_reg <= {A_reg[30:0], A_bit};
                B_reg <= {B_reg[30:0], B_bit};
                bit_counter <= bit_counter + 1;
                trigger_add <= 0;
            end else begin
                internal_A <= A_reg;
                internal_B <= B_reg;
                trigger_add <= 1;
                bit_counter <= 0;
            end
        end
    end

    // 呼叫內部浮點加法器
    wire [31:0] result;

    FloatingPointAdder core (
        .clk(clk),
        .rst_n(rst_n),
        .A(internal_A),
        .B(internal_B),
        .Out(result)
    );

    // 輸出結果（不需要 ready 訊號）
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            Out <= 0;
        end else if (trigger_add) begin
            Out <= result[30:0];
        end
    end

endmodule
