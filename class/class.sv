//--------------
  class b;
  rand int a;
  rand integer b;
  rand longint c;
  rand shortint d;
  endclass
module tb;
  b b1,b2;
initial begin
  b1=new();
  b1.randomize();
  b2=b1;
  $display("a=%d,b=%d,c=%d,d=%d",b1.a,b1.b,b1.c,b1.d);
end
//-------------
class a;
  int a;
  integer b;
  longint c;
  shortint d;
  byte e;
endclass
  class b;
    int a;
    integer b;
    longint c;
    shortint d;
    byte e;
  endclass
  module tb;
    initial begin
    a a1,a2;
    b b1;
    a1=new();
    a2=new();
    a1.a=5;
    a1.b=6;
    a1.c=7;
    a1.d=8;
    a1.e=9;
    a2=a1;
    $display("done");
    end
//------------------
class a#(type t=int unsigned,int size=8);
  rand t b;
  bit [size-1:0] c;
  function new(int d=6);
    c=d*2;
  endfunction
  function void post_randomize();
    $display("a=%d",b);
    $display("b=%d",c);
  endfunction
endclass
a#(byte unsigned,10)e;
module tb;
  initial begin
    e=new(5);
    e.randomize();
  end
//------------------  
class a;
  rand int unsigned a;
  rand bit[7:0] b;
  constraint c1{soft a>10; soft b<10;}
endclass
module tb;
  a a1;
  initial begin
    a1=new();
    a1.randomize() with{a<10;b>10;};
    $display("a=%d,b=%d",a1.a,a1.b);
  end
//------------------dynamic array one dia[]
class test;
  rand int a;
  rand integer b;
  rand bit[7:0]c;
  constraint c1{a inside{[1:20]};b inside{[21:30]};c inside{[31:40]};}
   function void post_randomize();
     $display("a=%0d,b=%0d,c=%0d",a,b,c);
  endfunction
endclass
module tb;
  test a[];
  test b;
  initial begin
    a=new[5];
  foreach(a[i])begin
    a[i]=new();
    b=new();
    b.randomize();
    a[i].a=b.a;
    a[i].b=b.b;
    a[i].c=b.c;
    $display("---------------------------");
    $display("a[%0d]=%0d ,b[%0d]=%0d,c[%0d]=%0d",i,a[i].a,i,a[i].b,i,a[i].c);
  end 
  end
 endmodule
//---------------dynamic array two[][]
class test;
  rand int a;
  rand integer b;
  rand bit[7:0]c;
  constraint c1{a inside{[1:20]};b inside{[21:30]};c inside{[31:40]};}
   function void post_randomize();
     $display("a=%0d,b=%0d,c=%0d",a,b,c);
  endfunction
endclass
module tb;
  test a[][];
  test b;
  initial begin
    a=new[5];
  foreach(a[i])begin
    a[i]=new[3];
  end
  foreach(a[i,j])begin
     a[i][j]=new();
     b=new();
    b.randomize();
    a[i][j].a=b.a;
    a[i][j].b=b.b;
    a[i][j].c=b.c;
    $display("---------------------------");
    $display("a[%0d][%0d]=%0d ,b[%0d][%0d]=%0d,c[%0d][%0d]=%0d",i,j,a[i][j].a,i,j,a[i][j].b,i,j,a[i][j].c);
  end 
  end
 endmodule

//------------------------------
class a#(type q=int unsigned);
  rand q a;
  rand q b;
  rand q c;
  constraint c1{a inside{[1:10]};b inside{[11:20]};c inside{[21:30]};}
  function void post_randomize();
    $display("a=%0d,b=%0d,c=%0d",a,b,c);
  endfunction
endclass
class b#(type t=byte,int size=5);
  rand t x;
  rand t y;
  rand bit[size-1:0]b;
  a#(byte unsigned) a[];
  rand int size1;
  constraint c1{x inside{[1:10]};y inside{[11:20]};b inside{[21:30]};}
  constraint c2{size1==10;}
  function void post_randomize();
    a=new[size1];
    foreach(a[i]) begin
      a[i]=new();
      a[i].randomize();
     end
    $display("%s", $typename(a));
    $display("x=%0d,y=%0d,b=%0d,size1=%0d",x,y,b,size1);
   endfunction
endclass
typedef  b#(int,10)c;
  module tb;
    initial begin
      c c2=new();
      c2.randomize();
      $display("%s", $typename(c2));
    end
  endmodule

//---------------------Use class as a return type in function
class A;
  int a;
  byte b;
  logic c;

  function A exp();
    int a = 12;
    byte b = 4;
    $display("a=%0d,b=%0d,c=%0d",a,b,c);
  endfunction
endclass

module tb;
  A a1;
  initial begin
    a1 = new();
    a1.exp();
  end
endmodule

//------------+:,-:
module tb;
  bit[0:63]a;
  initial begin 
    a='haabbccddeeffaabb;
    for(int i=0;i<8;i++)begin
        $display("a[%0d]=%h",i,a[(i*8)+:8]);
       end
    
    foreach(a[i]) begin
       $display("a[%0d]=%h",i,a[(i*8)+:8]);
      if(i==7) begin
        break;
      end
    end
      end
  
  bit[63:0]a;
       initial begin
        a='haabbccddeeffaabb;
         for(int i=7;i>=0;i--) begin
           $display("a[%0d]=%h",i,a[(i*8)+7 -: 8]);
             end
  
   foreach(a[i]) begin
     if(i<=7)begin
     $display("a[%0d]=%h",i,a[(i*8)+7 -:8]);
     end
    end
      end
         
endmodule
//              after pull this is the modfied statement  

  
  
  
  
  
