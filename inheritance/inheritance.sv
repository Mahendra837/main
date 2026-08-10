//-------------16-07-2026
//----------------this
  class a#(type q=int unsigned,int size =5);
  rand q a;
  rand q b;
  rand q c;
  function new(int a,integer b,bit[31:0] c);
    this.a=a;
    this.b=b;
    this.c=c;
    endfunction
  endclass
  typedef a#(byte,10) d;
  module tb;
    initial begin
      d d1=new(10,20,30);
     $display("%s", $typename(d1));
      $display("a=%0d,b=%0d,c=%0d",d1.a,d1.b,d1.c);
    end
  endmodule
//---------------------parent - child inheritance
class base_driver;
  int data;
  byte b;
   task reset_signals();
    data = 0;
    b = 0;
   $display("base_driver Reset_signal task");
  endtask
  
   task run_main();
     $display("base_driver run_main task");
  endtask
  
  virtual task drive();
    reset_signals();
    run_main();
    $display("base_drive drive task");
  endtask
endclass

class my_driver extends base_driver;
  int data;
  byte b;
  
  task reset_signals();
    $display("my_driver reset_signal task");
  endtask
  
    task run_main();
      $display("my_driver run_main task");
  endtask
  
    task drive();
      reset_signals();
      run_main();
      super.drive();
      $display("my_driver drive task");
  endtask
  endclass

module tb;
  base_driver b1;
  my_driver d1;
  initial begin
    d1 = new();
    b1 = d1;
    b1.drive();
  end
endmodule

//-------------protected--Inside the same class
                      -- Inside derived (child) classes
class a;
  rand protected int unsigned a;
  rand protected integer unsigned b;
  rand protected bit [31:0]  c;
  
  constraint c1{a inside {[1:20]};b inside {[20:30]};c inside {[30:40]};}
  
  function void post_randomize();
    $display("a=%0d,b=%0d,c=%0d",a,b,c);
  endfunction
endclass

class b extends a;
 rand protected byte unsigned a;
  rand protected int unsigned b;
  rand protected logic [31:0]  c;
  constraint c2{a inside {[1:20]};b inside {[20:30]};c inside {[30:40]};}

  function void post_randomize();
      super.post_randomize();
    $display("a=%0d,b=%0d,c=%0d",a,b,c);
     endfunction
endclass

module tb;
   b a2;
  initial begin
    a2=new();
    a2.randomize();
    //$display("a=%0d,b=%0d,c=%0d",a2.a,a2.b,a2.c);
  end
endmodule
//--------------local--Only inside the same class
 class a#(type t=int, int size =5); //parameter is not overriding 
  rand local int unsigned a;
  rand local integer unsigned b;
  rand local bit [31:0]  c;
   
  constraint c1{a inside {[1:20]};b inside {[20:30]};c inside {[30:40]};}
  
   function void post_randomize();
    $display("a=%0d,b=%0d,c=%0d",a,b,c);
  endfunction
endclass

// class b extends a;
//   constraint c1{a inside {[1:20]};b inside {[20:30]};c inside {[30:40]};}
// function void post_randomize();
//     $display("a=%d,b=%d,c=%d",a,b,c);
//   endfunction
// endclass

module tb;
   a a2;
  initial begin
    a2=new();
    a2.randomize();
    $display("a=%d,b=%d,c=%d",a2.a,a2.b,a2.c);
  end
endmodule
//----------default public
class a;
  rand  int unsigned a;
  rand  byte b;
  rand  integer c;
  constraint c2{a inside {[1:20]};b inside {[20:30]};c inside {[30:40]};}
endclass

class b extends a;
  rand  int unsigned a;
  rand  integer unsigned b;
  rand  bit [31:0]  c;
  
  constraint c1{a inside {[1:20]};b inside {[20:30]};c inside {[30:40]};}

  function void post_randomize();
  $display("a1=%0d,b1=%0d,c1=%0d",a,b,c);
  endfunction
endclass

module tb;
  a a1;
   b b1;
  initial begin
    a1=new();
    a1.randomize();
    $display("a=%0d,b=%0d,c=%0d",a1.a,a1.b,a1.c);
    b1=new();
    b1.randomize();
    a1=b1;
    $display("a=%0d,b=%0d,c=%0d",a1.a,a1.b,a1.c);
  end
endmodule 
//-------------------------------17/07/2026
//----------------------------------------------
class A;
  rand int a;
  rand int b;
  
  constraint ca{a inside{[5:10]};b inside{[5:10]};}
    
  function void post_randomize();
      $display("class A & b values");
      $display("a=%0d,b=%0d",a,b);
  endfunction
endclass

class B;
  rand int c;
  rand int d;
  
  constraint ca{c inside{[5:10]};d inside{[5:10]};}
    
  function void post_randomize();
      $display("class c & d values");
      $display("c=%0d,d=%0d",c,d);
  endfunction
 
endclass

class C;
  rand int e;
  rand int f;
  
  constraint ca{e inside{[5:10]};f inside{[5:10]};}
  
  function void post_randomize();
    $display("class e & f values");
    $display("e=%0d,f=%0d",e,f);
  endfunction
endclass

class parent #(type a1=A,type b1=B,type c1=C);
   a1 a2;
   b1 b2;
   c1 c2;
  rand int g;
  constraint c5{g>0;g<5;}
  function new();
    a2 = new();
    b2=new();
    c2=new();
  endfunction  
endclass

class child extends parent;
  rand  bit[3:0] y;
  int x;
  parent p;
 
  function new();
    super.new();
//     p=new();
  endfunction
 
  function void post_randomize();
    a2.randomize();
    b2.randomize();
    c2.randomize();
    $display("----------CHILD DATA-----------");
  endfunction
 
  function void display();
    x=y+(a2.a+a2.b+b2.c+b2.d+c2.e+c2.f);
    $display("x=%0d,y=%0d,p.g=%0d",x,y,g);
  endfunction
 
endclass

module test;
  child ch;
  initial begin
    ch=new();
    ch.randomize();
    ch.display();
  end
endmodule

//---------------------------------super
class a#(type t=int,int size=10);
  rand t a;
  rand t b;
  rand t c;
  
  constraint c2{a inside{[1:5]};b inside{[5:10]};c inside{[10:15]};}
  
  function void driver();
    $display("a-driver");
  endfunction
  
  function void reset();
    $display("a-reset");
    $display("f=%0d,g=%0d,h=%0d",a,b,c);
  endfunction
endclass

class b extends a;
  rand int a;
  rand integer b;
  rand byte c;
  rand longint d;
  rand shortint e;
  
  constraint c1{a inside{[1:5]};b inside{[5:10]};c inside{[10:15]};d inside{[15:20]};e inside{[20:25]};}
 
  function void driver();
    $display("b-driver");
    super.driver();
  endfunction
  
  function void reset();
    $display("b-reset");
    $display("a=%0d,b=%0d,c=%0d,d=%0d,e=%0d",a,b,c,d,e);
    super.reset();
  endfunction
endclass

module tb;
  a#(logic[4:0],20) a1;
  b b1;
  initial begin
    a1=new();
    a1.randomize();
    $display("%s", $typename(a1));
    $display("f=%0d,g=%0d,h=%0d",a1.a,a1.b,a1.c);
    b1=new();
    b1.randomize();
    b1.driver;
    b1.reset;
    $display("%s", $typename(b1));
  end
endmodule
//-----------------------18-07-2026
//----------------poly
class top;
  rand int a;
  rand bit[3:0]b;
 
  constraint c1{a>0;a<5;b>0;b<5;}
 
    task drive();
    $display("----------this is top -------------------------");
    a=3*b;
    $display("top drive a=%0d",a);
  endtask
 
  virtual function void  reset();
    $display("top reset a=%0d,b=%0d",a,b);
   
  endfunction
 
  virtual function void display();
    $display("top inside");
    $display("top inside display");

  endfunction
 
endclass

class A extends top;

   task drive();
     $display("------- A inside drive--------");
//       super.drive();
  endtask
 
 function void  reset();
   $display("-----------A inside reset-----------");
    //super.reset();
  endfunction
 
 function void display();
   $display("------------A inside display-----------");
      //super.display();
 endfunction
   
 endclass

module tb;
  A a1;
  top p;
  initial begin
    a1=new();
    a1.randomize();
    p=a1;
        p.drive();
        p.reset();
        p.display();
  end
endmodule
//--------------------------
class top;
  rand int a;
  rand bit[3:0]b;
 
  constraint c1{a>0;a<5;b>0;b<5;}
 
   task drive();
    $display("----------this is top -------------------------");
    a=3*b;
    $display("top drive a=%0d",a);
  endtask
 
  virtual function void  reset();
    $display("top reset a=%0d,b=%0d",a,b);
  endfunction
 
  virtual function void display();
    $display("top inside");
    $display("top inside display");
  endfunction
 
endclass

class A extends top;

   task drive();
     $display("------- A inside drive--------");
      super.drive();
  endtask
 
 function void  reset();
   $display("-----------A inside reset-----------");
    super.reset();
  endfunction
 
 function void display();
   $display("------------A inside display-----------");
      super.display();
 endfunction
   
 endclass

//-------------

class B extends A;
 
   task drive();
    $display("------- B inside drive--------");
    super.drive();
  endtask
 
   function void  reset();
    $display("-----------B inside reset-----------");
    super.reset();
  endfunction
 
  function void display();
    $display("------------ B inside display-----------");
      super.display();
    endfunction
   
 endclass
//------------
class C extends B;
 
  task drive();
   $display("------- C inside drive--------");
    super.drive();
   endtask
 
  function void  reset();
   $display("-----------C inside reset-----------");
    super.reset();
  endfunction
 
    function void display();
    $display("------------C inside display-----------");
      super.display();
    endfunction
   
 endclass
 
//--------
class D extends C;
 
  task drive();
  $display("------- D inside drive--------");
    super.drive();
  endtask
 
   function void  reset();
   $display("----------- D inside reset-----------");
    super.reset();
  endfunction
 
  function void display();
   $display("------------ D inside display-----------");
      super.display();
  endfunction
 endclass

module test;
      A a;
      B b,b1;
      C c;
      D d,d1;
      top p;
      initial begin
        d=new();
        d.randomize();
        p=d;
        if($cast(d1,p))
          $display("success");
        else
          $display("not");
        d1.drive();
        d1.reset();
        d1.display();
      end
endmodule
//--------------------return
class trans;
  int a;
  function string name();
    return "digicomm";
  endfunction
endclass
  module tb;
    trans t;
    initial begin
    t=new();
      $display("%s",t.name());
    end
  endmodule
//-------------------return class
class trans;
  int a;
  function trans name();
    int b =15;
    trans t;
    t=new();
    b=20;
    $display("b=%d",b);
    return t;
  endfunction
endclass
  module tb;
    trans t1;
    initial begin
    t1=new();
    t1=t1.name();
    t1.a=30;
      $display("a=%d",t1.a);
    end
  endmodule
//-----------------virtual class
virtual class a;
  pure virtual function void name();
    pure virtual function void display();
      endclass
     
      class b extends a;
        function void name();
          $display("this is name");
        endfunction
        
        function void display();
          $display("this is display");
        endfunction
      endclass

  module tb;
    b b1;
    initial begin
      b1=new();
      b1.name();
      b1.display();
    end
  endmodule
