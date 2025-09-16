module spi_master
  #(parameter clk_div_half_bit = 10)
  (
  input logic clk,
  input logic rst,
  input logic [1:0]spi_mode,
  input logic tx_data_valid,
  //input logic [1:0] slv_slct,
  input logic MISO_signal
  output logic busy,
//  output logic cs1,cs2,cs3,
  output logic spi_clk
  output logic MOSI_signal,
    output logic rx_data_valid
);
  logic cpol,cpha;
  logic clk_div_half_bit;
  logic [$clog2(2*clk_div_half_bit)-1:0] spi_clk_counter;
  logic leading_edge,trailing_edge;
  logic [7:0] mosi_data;//for backup
  logic tx_data_vld //backup
  logic [2:0] tx_counter;
  logic [2:0] rx_counter;
  logic [4:0] spi_clk_edge_counter //counts upto 16 clocks 
  logic [7:0] MOSI_data;
  logic [7:0] MISO_data;
  
  
    assign cpol = spi_mode[1];
    assign cpha = spi_mode[0];
  // for spi clock generation
  always@(posedge clk or negedge rst) begin
    if(rst) begin
      tx_busy<=1'b1;
      spi_clk_counter<=1'b0;    
      leading_edge<=1'b0;
      trailing_edge<=1'b0;
      spi_clk_edge<=1'b0;
      spi_clk<=cpol;
    end
    
    else begin
      leading_edge<=1'b0;
      trailing_edge<=1'b0;
      
      if(tx_data_vld) begin
        spi_clk_edge<=16;
        tx_busy<=1'b1;
        spi_clk_counter<=1'b0;
      end
      
      else if(spi_clk_edge>0) begin
        tx_busy<=1'b1;
        
        if(spi_clk_counter == (2*clk_div_half_bit)-1) begin
          spi_clk_counter <= 1'b0;
          spi_clk_edge <= spi_clk_edge-1;
          trailing_edge <= 1'b1;
          spi_clk <= ~spi_clk;
        end
        else if(spi_clk_counter == clk_div_half_bit) begin
          spi_clk_counter <= spi_clk_counter+1'b1;
          spi_clk_edge <= spi_clk_edge -1;
          leading_edge <=1'b1;
          spi_clk <= ~spi_clk;
        end
        else begin
          spi_clk_counter <= spi_clk_counter+1'b1;
        end
      end
      else begin
        tx_busy<=1'b0;
        assign spi_clk <= cpol;
      end
    end
  end
  
  //MOSI
  
   always@(posedge clk or negedge rst) begin
     if(rst) begin
       mosi_data<=8'h0;
       tx_data_vld <= 0;
     end
     else begin
       tx_data_vld=tx_data_valid  //backing up data valid signal to backup the mosi data from higher module
       if (tx_data_vld) begin
         mosi_data<=MOSI_data;
       end
     end
   end
  
  always@(posedge clk or negedge rst) begin
    if(rst) begin
      mosi_data<=8'h0;
      tx_counter<=3'b111;
    end
    else begin
      if(!busy) begin
        tx_counter<=3'b111;
      end
      else if(tx_data_vld & ~cpha) begin
        MOSI_signal <= mosi_data[3'b111];
        tx_counter <= 3'b110;
      end
      else if((leading_edge & cpha )| (trailing_edge & ~cpha)) begin
        MOSI_signal <= mosi_data[tx_counter];
        tx_counter <= tx_counter-1;
      end
    end
  end
  
  //MISO
  always@(posedge clk or negedge rst) begin
    if(rst) begin
      rx_data_valid<=1'b0;
      rx_counter<=3'b111;
      busy<=1;
      MISO_data<=8'b0;
    end
      else begin
        rx_data_valid<=1'b0;
        if(!busy) begin
          rx_counter<=3'b111;
        end
        else if((~cpha & leading_edge) | (cpha & trailing_edge)) begin
          MISO_data[rx_counter]<=MISO_signal;
          rx_counter<=rx_counter-1;
          if(rx_counter==3'b000)begin
            rx_data_valid<=1;
          end
        end
      end
  end
endmodule
  
        
          
              
      
  
  
        
        
      
     
     
       
  

          
          
           
        
      
      
  
  
