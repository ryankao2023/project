// test_with_avc.v
`timescale 1ns / 1ns

module Test;
  reg clk;
  reg rst_n;
  reg A_bit;
  reg B_bit;
  wire [30:0] Out;

  // Instantiate your design (不含 ready)
  FloatingPointAdder_SequentialInput uut (
    .clk(clk),
    .rst_n(rst_n),
    .A_bit(A_bit),
    .B_bit(B_bit),
    .Out(Out)
  );

  // Clock generation
  always #50 clk = ~clk;

  // 測試定義
  reg [31:0] A_data [0:3];
  reg [31:0] B_data [0:3];
  integer i, j;

  // === AVC 檔案輸出 ===
  integer avc_file;
  integer k;

  initial begin
    // 開檔
    avc_file = $fopen("Vector.avc","w");
    // FORMAT line (名稱需與 SmarTest pin config 一致)
    $fdisplay(avc_file,
      "FORMAT clk, rst_n, A_bit, B_bit, Out[30:0];");
  end

  // 每個 clock 上升沿輸出一筆向量
  always @(posedge clk) begin
    // 輸入部分：clk, rst_n, A_bit, B_bit
    $fwrite(avc_file, "R1 std %b %b %b %b ",
            clk, rst_n, A_bit, B_bit);
    // 輸出部分：Out[30:0] -> L/H/X
    for (k = 30; k >= 0; k = k - 1) begin
      if (Out[k] === 1'b0)      $fwrite(avc_file,"L");
      else if (Out[k] === 1'b1) $fwrite(avc_file,"H");
      else                      $fwrite(avc_file,"X");
    end
    $fwrite(avc_file, ";\n");
  end
  // === 以上為 AVC 檔案輸出 ===


  initial begin
    clk   = 0;
    rst_n = 0;
    A_bit = 0;
    B_bit = 0;

    // 測試初始化
    A_data[0] = 32'b01000001001101100000000000000001; // 11.375
    B_data[0] = 32'b01000000101100100000010000011011; // 5.563

    A_data[1] = 32'b01000010011011111110101110000101; // 59.979
    B_data[1] = 32'b01000000110100000000000000000000; // 6.5

    A_data[2] = 32'b01000100011110100010000000000000; // 1000.5
    B_data[2] = 32'b01000100011101010110100111011011; // 981.654

    A_data[3] = 32'b01000100000010010111111100101011; // 549.987
    B_data[3] = 32'b01000000101100100000010000011001; // 5.563

    #125 rst_n = 1;

    // 逐組測試
    for (i = 0; i < 4; i = i + 1) begin
      // Bit-by-bit 輸入 A 和 B (MSB -> LSB)
      for (j = 31; j > 0; j = j - 1) begin
        A_bit = A_data[i][j];
        B_bit = B_data[i][j];
        #100;
      end
      // 輸入完後等幾個 clock 給核心加法處理時間
      #200;
      $display("Test Case %0d Result: %b", i, Out);
    end

    #5000
    $finish;
  end

endmodule
