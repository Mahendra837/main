//----------------21-07-2026
//-----------------1-dia packed
module tb;
  logic[7:0]a;  ////big-endian
  logic[0:7]b;  ////low-endian
  initial begin
    foreach(a[i]) begin
      a[i]=$urandom_range(0,40);
      $display("a[%0d]=%0d",i,a[i]);
      $display("$dimensions = %0d",$dimensions(a));
      $display("$unpacked_dimensions = %0d",$unpacked_dimensions(a));
    $display("$left = %0d",$left(a,1));
    $display("$right = %0d",$right(a,1));
    $display("$low = %0d",$low(a,1));
     $display("$high = %0d",$high(a,1));
    $display("$increment = %0d",$increment(a,1));
    $display("$size = %0d",$size(a,1));
    $display("-------------");
    end
    foreach(b[i]) begin
      b[i]=$urandom_range(20,40);
      $display("b[%0d]=%0d",i,b[i]);
      $display("$dimensions = %0d",$dimensions(b));
      $display("$unpacked_dimensions = %0d",$unpacked_dimensions(b));
      $display("$left = %0d",$left(b,1));
      $display("$right = %0d",$right(b,1));
      $display("$low = %0d",$low(b,1));
      $display("$high = %0d",$high(b,1));
      $display("$increment = %0d",$increment(b,1));
      $display("$size = %0d",$size(b,1));
      $display("-------------");
    end
  end
    endmodule
//----------------2-dia big_endian,low_endian
module tb;
  logic[7:0]a[4];  ////[7:0]-big-endian,[0:3]-low-endian,-it is preffered
  logic[7:0]b[3:0];  ////[0:7]-low_endian,[3:0]-big_endian
  initial begin
    foreach(a[i]) begin
      a[i]=$urandom_range(0,40);
      $display("a[%0d]=%0d",i,a[i]);
      $display("$dimensions = %0d",$dimensions(a));
      $display("$unpacked_dimensions = %0d",$unpacked_dimensions(a));
    $display("$left = %0d",$left(a,1));
    $display("$right = %0d",$right(a,1));
    $display("$low = %0d",$low(a,1));
     $display("$high = %0d",$high(a,1));
    $display("$increment = %0d",$increment(a,1));
    $display("$size = %0d",$size(a,1));
      $display("-------------");
      $display("$left = %0d",$left(a,2));
      $display("$right = %0d",$right(a,2));
      $display("$low = %0d",$low(a,2));
      $display("$high = %0d",$high(a,2));
      $display("$increment = %0d",$increment(a,2));
      $display("$size = %0d",$size(a,2));
    end
    foreach(b[i]) begin
      b[i]=$urandom_range(20,40);
      $display("b[%0d]=%0d",i,b[i]);
      $display("$dimensions = %0d",$dimensions(b));
      $display("$unpacked_dimensions = %0d",$unpacked_dimensions(b));
      $display("$left = %0d",$left(b,1));
      $display("$right = %0d",$right(b,1));
      $display("$low = %0d",$low(b,1));
      $display("$high = %0d",$high(b,1));
      $display("$increment = %0d",$increment(b,1));      ////left>right=1,left<right=-1
      $display("$size = %0d",$size(b,1));
      $display("-------------");
      $display("$dimensions = %0d",$dimensions(b));
      $display("$unpacked_dimensions = %0d",$unpacked_dimensions(b));
      $display("$left = %0d",$left(b,2));
      $display("$right = %0d",$right(b,2));
      $display("$low = %0d",$low(b,2));
      $display("$high = %0d",$high(b,2));
      $display("$increment = %0d",$increment(b,2));
      $display("$size = %0d",$size(b,2));
    end
  end
    endmodule

//------------- stream operators
module tb;
  logic [7:0]a[4];
  bit [31:0]b,c;
  initial begin
    a[0]=8'hab;
    a[1]=8'hcd;
    a[2]=8'hef;
    a[3]=8'h12;
    b={>>8{a}};  ////left to right
    $display("b=%h",b);
    {<<8{c}}=b;   ////right to left
    $display("c=%h",c);
  end
  endmodule

module tb;
  logic[31:0]b,c;
  initial begin
    logic[7:0]addr=8'hab;
    logic[7:0]data=8'hcd;
    logic[7:0]prem=8'hef;
    logic[7:0]dom=8'h12;
    b={>>8{addr,data,prem,dom}};
    $display("b=%h",b);
    {>>8{addr,data,prem,dom}}=b;
    $display("addr=%h,data=%h,prem=%h,dom=%h",addr,data,prem,dom);
    {<<16{c}}=b;
    $display("c=%h",c);
     end
endmodule

//-------------nested stream operators
module tb;
  logic[31:0]a,b;
  initial begin
    a='haabbccdd;
    b={>>byte{{>>byte{{<<byte{a}}}}}};
    $display("b=%h",b);
  end
endmodule
//-------------22/07/2026
//--------------------0perators
module tb;
  int a=25;
  int b;
  logic [7:0]c;
  logic[7:0]d;
  logic[15:0]e;
  logic[31:0]f;
  initial begin

    ////( = binary assignment operator)
    b=a;             
    $display("b=%0d",b);

    ////(+,-,*,%,/  binary arithmetic assignment)
    a+=5;              
    $display("a=%0d",a);
    a-=5;
   $display("a=%0d",a);
    a*=5;
   $display("a=%0d",a);
    a/=5;
   $display("a=%0d",a);
    a=a**5;
    $display("a=%0d",a);
    a%=5;
    $display("a=%0d",a);
   
    ////( binary bitwise assigment)
    c &=8'b10111011;
    $display("c=%b",c);
    c |=8'b11011001;
    $display("c=%b",c);
    c ^=8'b10101110;
    $display("c=%b",c);   
    c ^=~8'b10101101;
    $display("c=%b",c);

     ////( binary logical shift assigment  a<<2=left shift,a>>2=right shift)
    c =8'b10101110; 
    $display("c=%b",c); 
    c<<=2;
   $display("c=%b",c); 
    c>>=2;
    $display("c=%b",c); 

    ////( binary arithmetic shift assigment a<<<= left shift is same as logical,a>>>2=right shift msb bit updated 0,1 it must be signed) 
    c<<<=2;
   $display("c=%b",c); 
    c>>>=2;
    $display("c=%b",c); 

    ////(conditional operator)
    a=5;
    $display("a=%0d",a);
    a=(a==5)?1:0;
    $display("a=%0d",a);

    ////(Unary arithmetic operators)
    a=5;
    $display("a=%0d",a);
    a=-5;
    $display("a=%0d",a);

    ////(Unary bitwise negation operator)
    a=~5;
    $display("a=%b",a);

    ////(Unary logical negation operator)
    a=!10;
    $display("a=%b",a);

    ////(Unary reduction operators)
    c =& 8'b10111011;
    $display("c=%b",c); 
    c =~& 8'b11111111;
    $display("c=%b",c); 
    c =| 8'b10111011;
    $display("c=%b",c); 
    c =~| 8'b10111111;
    $display("c=%b",c); 
    c =^ 8'b10111011;
    $display("c=%b",c);
    c =~^ 8'b11101110;
    $display("c=%b",c);
    c =^~ 8'b10111011;
    $display("c=%b",c);

    ////(Binary logical operators)
    c=10;
    d=15;
    if(c && d)
      $display("1");
    else
      $display("0");
    $display("a=%d",c||d);
    $display("b=%d",!d);
    $display("c=%d",!c);

    ////(Binary relational operators)
    $display("d=%d",c < d);
    $display("e=%d",c > d);
    $display("f=%d",c <= d);
    $display("g=%d",c >= d);

    ////( Binary logical equality operators)
    c=8'b10111001;
    d=8'b10101101;
    if(c == d)
      $display("1");
    else
      $display("0");
    $display("a=%d",c != d);
     $display("b=%d",c !== d);
    $display("c=%d",c === d);

    ////( Binary case equality operators)
    c=8'b10x11z01;
    d=8'b10x11z01;
    if(c === d)
      $display("1");
    else
      $display("0");
    $display("a=%d",c != d);
    $display("b=%d",c !== d);
    $display("c=%d",c == d);

    ////( Binary wildcard equality operators)
    c=8'b10z1zz0z;
    d=8'b10011101;
    if(d ==?c)
      $display("1");
    else
      $display("0");
    $display("a=%d",d !=? c);
    c=8'b10011z0x;
    d=8'b10x1xz0x;
    if(c ==?d)
      $display("1");
    else
      $display("0");
    $display("a=%d",c !=? d);

    ////(Unary increment, decrement operators)
    a=8;
    a++;
    $display("a=%0d",a);
    b=a--;
    $display("a=%0d,b=%0d",a,b);

    ////(Concatenation, replication operators)
    c=8'b10011z0x;
    d=8'b10x1xz0x;
    e={c,d};
    $display("e=%0b",e);
    f={2{c,d}};
    $display("f=%0b",f);
  end
endmodule
//---------------"updated"
//---------------'this is pull file"
