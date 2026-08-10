//----------1
module top();
  reg          y;
  reg          sel;
  reg          I0, I1;
  wire  [1:0]  D;
  wire         z;
  test dut (
    .y  (y),
    .sel  (sel),
    .I0 (I0),
    .I1 (I1),
    .D  (D),
    .z  (z)
  );
  initial begin
    $monitor("sel=%0d, I0=%0d, I1=%0d, z=%0d, y=%0d, D=%0b",
              sel, I0, I1, z, y, D);
    y  = 0;
    sel  = 0;
    I0 = 0;
    I1 = 0;
    #10;
    y  = 1;
    sel  = 0;
    I0 = 1;
    #5;
    sel  = 1;
    I1 = 0;
    #50;
    $finish;
  end
endmodule
 
///-------------27/07/2026
//----Compiler Directives
//--------`define,`ifdef,`elsif,`else,'endif
`define WIDTH 16
`define DEPTH 20
module test;
  logic [15:0]a;
  int b;
  integer c;
  bit[19:0]d;
  
  `ifdef WIDTH
  initial begin
    a=$urandom_range(0,5);
    b=$urandom_range(5,10);
    $display("a=%0d",a);
    $display("b=%0d",b);
  end
  
  `elsif DEPTH
   initial begin
     c=$urandom_range(10,15);
     d=$urandom_range(15,20);
     $display("c=%0d",c);
     $display("d=%0d",d);
  end
  
  `else
  initial begin
    a=$urandom_range(0,5);
    b=$urandom_range(5,10);
    $display("a=%0d",a);
    $display("b=%0d",b);
    c=$urandom_range(10,15);
    d=$urandom_range(15,20);
    $display("c=%0d",c);
    $display("d=%0d",d);
  end
  `endif
endmodule
  
//------`define,`ifndef,`elsif,`else,'endif
`define WIDTH 16
`define DEPTH 20
module test;
  logic [15:0]a;
  int b;
  integer c;
  bit[19:0]d;
  
  `ifndef WIDTH
  initial begin
    a=$urandom_range(0,5);
    b=$urandom_range(5,10);
    $display("a=%0d",a);
    $display("b=%0d",b);
  end
  
  `elsif DEPTH
   initial begin
     c=$urandom_range(10,15);
     d=$urandom_range(15,20);
     $display("c=%0d",c);
     $display("d=%0d",d);
  end
  
  `else
  initial begin
    a=$urandom_range(0,5);
    b=$urandom_range(5,10);
    $display("a=%0d",a);
    $display("b=%0d",b);
    c=$urandom_range(10,15);
    d=$urandom_range(15,20);
    $display("c=%0d",c);
    $display("d=%0d",d);
  end
  `endif
endmodule

//----`define,`ifndef,`elsif,`else,`endif,`undef
`define WIDTH 16
`define DEPTH 20
 `undef DEPTH 
module test;
  logic [15:0]a;
  int b;
  integer c;
  bit[19:0]d;
  
 `ifndef WIDTH
  initial begin
    
    a=$urandom_range(0,5);
    b=$urandom_range(5,10);
    $display("a=%0d",a);
    $display("b=%0d",b);
  end
  
  `elsif DEPTH
   initial begin
     c=$urandom_range(10,15);
     d=$urandom_range(15,20);
     $display("c=%0d",c);
     $display("d=%0d",d);
  end
  
  `else
  initial begin
    a=$urandom_range(0,5);
    b=$urandom_range(5,10);
    $display("a=%0d",a);
    $display("b=%0d",b);
    c=$urandom_range(10,15);
    d=$urandom_range(15,20);
    $display("c=%0d",c);
    $display("d=%0d",d);
  end
  `endif
endmodule

//`define,`ifndef,`elsif,`else,`endif,`undef,`undefineall
`define WIDTH 16
`define DEPTH 20
 `undefineall 
module test;
  logic [15:0]a;
  int b;
  integer c;
  bit[19:0]d;
  
 `ifdef WIDTH
  initial begin
    
    a=$urandom_range(0,5);
    b=$urandom_range(5,10);
    $display("a=%0d",a);
    $display("b=%0d",b);
  end
  
  `elsif DEPTH
   initial begin
     c=$urandom_range(10,15);
     d=$urandom_range(15,20);
     $display("c=%0d",c);
     $display("d=%0d",d);
  end
  
  `else
  initial begin
    a=$urandom_range(0,5);
    b=$urandom_range(5,10);
    $display("a=%0d",a);
    $display("b=%0d",b);
    c=$urandom_range(10,15);
    d=$urandom_range(15,20);
    $display("c=%0d",c);
    $display("d=%0d",d);
  end
  `endif
endmodule
 
//----- `define using expression
`define t1(a,b) ((a>b)?a:b)
module tb;
  int result;
  initial begin
    result=`t1(5,6);
    $display("result=%0d",result);
  end
endmodule

//------default-nettype

`default_nettype wire
module t1(input bit a,input bit);
  assign y=a+b;
  assign temp=a*b;
  initial begin
    $display("y=%0d,temp=%0d",y,temp);
  end
endmodule

//---------`timescale
`timescale 1ns/10ps

module test;
  bit[9:0]a[];
  logic[9:0]b;
  
  initial begin
    a=new[10];
    foreach(a[i])
    begin
      a[i]=i;
    end
   #10 a[0]=1;
   #12.5 a[1]=2;
    #125.4 a[2]=3;
   foreach(a[i])
     begin     
     $display("%t,a[%0d]=%0d",$time,i,a[i]);
     $display("%f,a[%0d]=%0d",$realtime,i,a[i]);
     $display("%t,a[%0d]=%0d",$stime,i,a[i]);
   end
  end
endmodule

//-------package
package a;
int a;
int b;
function void add(input int x=5,output int y);
  y=x*3;
  $display("y=%0d",y);
endfunction
endpackage

package b;
import a::a,a::b,a::add;
export a::*;
int c;
int d;
function void sub(input int z=6,output int a);
  a=z*4;
  $display("a=%0d",a);
endfunction
endpackage

module top;
  import b::*;
  int result;
  initial begin
    a=15;
    b=10;
    c=a+b;
    d=c;
    $display("a=%0d",a);
    $display("b=%0d",b);
    $display("c=%0d",c);
    $display("d=%0d",d);
    sub(5,result);
    add(4,result);
  end
endmodule
