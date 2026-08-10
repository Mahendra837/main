//---------------23/07/2026
//-------------------class                                         
class driver;
  int result;
  virtual ram_if.driver vif1;
  
  function new(virtual ram_if.driver vif1);
    this.vif1=vif1;
  endfunction
  
  task start();
  vif1.display(2,3,4,result);
  vif1.add(5,5,result);
  endtask
  
endclass

//--------------interface
interface ram_if#(type T = logic,int size=8);
  
  T data;
  T [size-1:0]addr;
  T [size-1:0] prem;
  T [size-1:0] packet;
  T[size-1:0] d;
  
  function void display(logic[3:0]a,logic[2:0]b,logic[4:0]c,logic[7:0]d);
    d=a+b+c;
    $display("d=%d",d);
  endfunction
  
modport master (input addr,
                  input prem,
                  input packet,
                  output d,
                  import function void display(logic[3:0]a,logic[2:0]b,logic[4:0]c,logic[7:0]d),
                  import function add(input logic[7:0]addr,input logic[7:0]prem,output logic[7:0]packet));
                    
                
modport slave (export function add(input logic[7:0]addr,input logic[7:0]prem,output logic[7:0]packet));
               

modport driver(input addr,
                input prem,
                input packet,
                output d,
                import function void display(logic[3:0]a,logic[2:0]b,logic[4:0]c,logic[7:0]d),
                import function add(input logic[7:0]addr,input logic[7:0]prem,output logic[7:0]packet));
                                
endinterface
//---------------master
module master(ram_if.master vif);
  int result;
  
  initial begin
    vif.display(2,3,15,result); 
    vif.add(7,9,result);
  end
                   
endmodule

//-------------------slave

 module slave(ram_if.slave dif);
  
   function dif.add(input logic[7:0]addr,input logic[7:0]prem,output logic[7:0]packet);
     packet=(addr*prem);
    $display("packet=%d",packet);
  endfunction
  
endmodule                               
//-----------top
module top;
  ram_if if1();
  master dut1(.vif(if1));
  slave dut2(.dif(if1));
  driver drv;
  initial begin
    drv=new(if1);
    drv.start();
   end
endmodule
//-----------------------------------------------
//Interface
//------------------------------------------------
interface my_if #(type t = int);

  t a, b, c;
  t sum, sub, mult;

  function automatic t add(input t x, input t y, input t z);
    return x + y + z;
  endfunction

  function automatic t subtract(input t x, input t y, input t z);
    return x - y - z;
  endfunction

  function automatic t mul(input t x, input t y, input t z);
    return x * y * z;
  endfunction

  task automatic reset_if();
    a    = 0;
    b    = 0;
    c    = 0;
    sum  = 0;
    sub  = 0;
    mult = 0;
  endtask

  task automatic display_if();
    $display("--------------------------------");
    $display("a    = %0d", a);
    $display("b    = %0d", b);
    $display("c    = %0d", c);
    $display("sum  = %0d", sum);
    $display("sub  = %0d", sub);
    $display("mult = %0d", mult);
    $display("--------------------------------");
  endtask

  modport GEN (
      output a, b, c,
      import reset_if
  );
    
  modport DUT (
      input  a, b, c,
      output sum, sub, mult,
      import add,
      import subtract,
      import mul,
      import display_if
  );

endinterface

    module generator(interface intf);

initial begin
    intf.reset_if();

    intf.a = 8'd50;
    intf.b = 8'd10;
    intf.c = 8'd10;
end
endmodule
      
      module dut(my_if intf);
initial begin
    #1;          

    intf.sum  = intf.add(intf.a, intf.b, intf.c);
    intf.sub  = intf.subtract(intf.a, intf.b, intf.c);
    intf.mult = intf.mul(intf.a, intf.b, intf.c);

    intf.display_if();
end

endmodule

module top;

  my_if #(logic [7:0]) intf();

    generator g1(intf);
    dut       d1(intf);

endmodule

//----------------interface
//------interface---------------------------
class A;
  virtual all_inf.cas c1;
  
  function new(virtual all_inf.cas c1);
    this.c1=c1;
  endfunction
  
  task body();
    c1.multiply(3,4);
  endtask
endclass


interface all_inf(input logic clk,input logic reset);
  logic [4:0]a;
  logic [4:0]b;
  logic[5:0]c;
  logic[5:0]d;
  logic[5:0]e;
  logic[7:0]f;
  
  function display();
    $display("a=%d,b=%d,c=%d,d=%d,e=%d,f=%d",a,b,c,d,e,f);
  endfunction
  
  task add(input logic[4:0]a_in,input logic[4:0]b_in);
    a=a_in;
    b=b_in;
    c=a+b;
  endtask
  
  task div(input logic[5:0]d_in);
    d=d_in;
    e=c/d;
  endtask
  
-------------modport for manager ----------------
  modport manager(
    input a,b,
    output c,f,
    import  add,
    export task multiply(input logic[3:0]a,input logic[3:0]b),
    import function display()
  );

---------modport for subordanate--------------
    modport sub(
      input c,d,
      output e,
      import task div(input logic[5:0]d),
        import task multiply(input logic[3:0]a,input logic[3:0]b),
      import function display()
    );

----------modport for class--------------     
      modport cas(
      input a,b,
      output f,
      import task multiply(input logic[3:0]a,input logic[3:0]b)
      );
endinterface

//----------------module 1---------------------------------
        module manager(all_inf.manager inf_m);
      //all_inf.manager inf_m  
        task inf_m.multiply(input logic[3:0]a,input logic[3:0]b);
          inf_m.f=(a*b);
          $display("a=%d,b=%d,inf_m.f=%d",a,b,inf_m.f);
        endtask  
   initial begin
    inf_m.add(7,8);
    inf_m.display();    
  end
endmodule
//-------------module 2------------------------------
      module subordanate(all_inf.sub inf_s);
//   all_inf.sub inf_s
  initial begin
//     inf_s.d=2;
//     inf_s.e=(inf_s.c/inf_s.d);
    inf_s.div(3);
    inf_s.display();
    inf_s.multiply(5,5);
    inf_s.display();   
  end
endmodule
//--------------------module  top ----------------------------- 
  module top();
  all_inf m();
  A a2;
  manager DUT(.inf_m(m));
  subordanate DUT2(.inf_s(m));
  initial begin
    a2=new(m);
    a2.body();
  end
endmodule
