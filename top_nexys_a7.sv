// device: xc7a100tcsg324-1
module top_nexys_a7 #()(
    input clock,         // clock, from board
    input reset,         // button n17 (middle)

    // input logic[15:0] SW,    // switches, use to enter value to shift
    output logic[15:0] LED  // leds, actual shifting result

);

  int counter;

  always @(posedge clock, posedge reset) begin
    if(reset) begin
      LED <= 16'b0101010101010101;
      counter <= 0;
    end else begin
      if(counter == 100_000_000) begin
        LED <= ~LED;
        counter <= 0;
      end else begin
        counter <= counter + 1;
      end
    end
  end

endmodule