//------------6/08/2026
//--------module method FUNCTION with static,automatic
module test;
  
  static int a;
          
  static function void t1();
    begin
    int i;
    automatic int j;
    a++;
    $display("a=%0d",a);
    j++;
      $display("j=%0d",j);
    i++;
      $display("i=%0d",i);
    end
    endfunction
    
   function automatic void t2();
     begin
      static int k;
       int l;
       k++;
       $display("k=%0d",k);
       l++;
       $display("l=%0d",l);
     end
   endfunction

function static void t3();
  begin
    automatic int m;
    m++;
    $display("m=%0d",m);
    a++;
    $display("a=%0d",a);
  end
endfunction
    
  
  initial begin
    t1();
    t1();
    t2();
    t2();
    t3();
    t3();
  end
endmodule


//--------module method task with static,automatic
module test;
  
  static int a;
           
  static task t1();
    begin
    int i;
    automatic int j;
    a++;
    $display("a=%0d",a);
    j++;
      $display("j=%0d",j);
    i++;
      $display("i=%0d",i);
    end
  endtask
    
   task automatic t2();
     begin
      static int k;
       int l;
       k++;
       $display("k=%0d",k);
       l++;
       $display("l=%0d",l);
     end
   endtask

task static  t3();
  begin
    automatic int m;
    m++;
    $display("m=%0d",m);
    a++;
    $display("a=%0d",a);
  end
endtask
    
  initial begin
    t1();
    t1();
    t2();
    t2();
    t3();
    t3();
  end
endmodule

//-------------class method function with static,automatic
class test;
  int a;
  int b;       
  
  function void t1();
    begin
    int i;
    static int j;
     b++;
     $display("b=%0d",b);
    i++;
    $display("i=%0d",i);
    j++;
    $display("j=%0d",j);
    end 
  endfunction

function automatic void t2();
  begin
    a++;
    $display("a=%0d",a);
    b++;
    $display("b=%0d",b);
  end
endfunction
  
  static function void t3();
    begin
      int k;
      static int l;
      k++;
      $display("k=%0d",k);
      l++;
      $display("l=%0d",l);
    end
  endfunction
  
  function static void t4();
    begin
      int m;
      a++;
      $display("a=%0d",a);
      m++;
      $display("m=%0d",m);
    end
  endfunction
endclass

module tb;
  test t5;
  initial begin
    t5=new();
    t5.t1();
    t5.t2();
    t5.t3();
    t5.t4();
    t5.t1();
    t5.t2();
    t5.t3();
    t5.t4();
  end
endmodule

//-------------class method function with static,automatic
class test;
  int a;
  int b;       
  
  task t1();
    begin
    int i;
    static int j;
     b++;
     $display("b=%0d",b);
    i++;
    $display("i=%0d",i);
    j++;
    $display("j=%0d",j);
    end 
  endtask

task automatic  t2();
  begin
    a++;
    $display("a=%0d",a);
    b++;
    $display("b=%0d",b);
  end
endtask
  
  static task t3();
    begin
      int k;
      static int l;
      k++;
      $display("k=%0d",k);
      l++;
      $display("l=%0d",l);
    end
  endtask
  
  task static  t4();
    begin
      int m;
      a++;
      $display("a=%0d",a);
      m++;
      $display("m=%0d",m);
    end
  endtask
endclass

module tb;
  test t5;
  initial begin
    t5=new();
    t5.t1();
    t5.t2();
    t5.t3();
    t5.t4();
    t5.t1();
    t5.t2();
    t5.t3();
    t5.t4();
  end
endmodule

//------------- function (return type)
class test;
  int a;
  int b;
  
  //-----------bit
  function bit[3:0] name(input int a1=2,b1=4);
    return(a1+b1);
  endfunction
  
     //----------logic
  function logic[3:0] name1(input int a1=3,b1=4);
    return(a1+b1);
  endfunction
  
       //--------byte
  function byte name2(input int a1=4,b1=4);
    return(a1-b1);
  endfunction
  
  
  //------longint
  function longint name3(input int a1=2,b1=4);
    return(a1*b1);
  endfunction
  
  //-------- shortint
  function shortint name4(input int a1=2,b1=4);
    return(a1%b1);
   endfunction
  
  //-------int
  function int name5(input int a1=2,b1=4);
    return(a1+b1);
  endfunction
  
  //------integer
  function integer name6(input int a1=2,b1=4);
    return(a1/b1);
  endfunction
  
  //--------real
  function real name7(input real a1=2,b1=4);
    return(a1+b1);
  endfunction
  
endclass

module tb;
  test t1;
  bit[3:0]x;
  logic[3:0]x1;
  byte x2;
  longint x3;
  shortint x4;
  int x5;
  integer x6;
  real x7;
  initial begin
    t1=new();
    x=t1.name(8,7);
    $display("x=%0d",x);
    x1=t1.name1(7,7);
    $display("x1=%0d",x1);
    x2=t1.name2(5,7);
    $display("x2=%0d",x2);
    x3=t1.name3(9,7);
    $display("x3=%0d",x3);
    x4=t1.name4(4,7);
    $display("x4=%0d",x4);
    x5=t1.name5(5,7);
    $display("x5=%0d",x5);
    x6=t1.name6(9,7);
    $display("x6=%0d",x6);
    x7=t1.name7(8.5,7.3);
    $display("x7=%0f",x7);
  end
endmodule

//--------------7/08/2026

//--------------function return using dynamic array
typedef int z[];
class test;
  int a;
  
  function z named(input int a,b);
    begin
    z a1;
    a1=new[3];
      a1[0]=a+b;
      a1[1]=a-b;
      a1[2]=a*b;
    return a1;
    end
  endfunction
endclass
  
module tb;
  test t;
  z x;
  initial begin
    t=new();
    x=t.named(5,4);
    $display("x=%p",x);
  end
endmodule
  
//------function (return) using queues  
typedef  int z[$];
class test;
  int a;
  
  function z name(input int a,b);
    begin
      z a1;
      a1.push_back(a+b);
      a1.push_front(a-b);
      a1.push_back(a*b);
    return a1;
    end
  endfunction
endclass
    
  module tb;
    test t;
    z x;
    initial begin
      t=new();
      x=t.name(5,9);
      $display("x=%p",x);
    end
  endmodule

//----------function (return) using associate array
typedef int z[int];
class test;
  int a;
  
  function z name(input int a,b);
    begin
    z a1;
      a1["add"]=a+b;
      a1["sub"]=a-b;
      a1["mul"]=a*b;
    return a1;
    end
  endfunction
endclass

  module tb;
    test t;
    z x;
    initial begin
      t=new();
      x=t.name($urandom_range(1,6),5);
    $display("Addition       = %0d", x["add"]);
    $display("Subtraction    = %0d", x["sub"]);
    $display("Multiplication = %0d", x["mul"]);
    end
  endmodule

//----------function (return) using associate array

typedef int z[string];
class test;
  int a;
  
  function z name(input string a,input int b);
    begin
    z a1;
      a1[a]=b;
      a1[a]=b;
      a1[a]=b;
    return a1;
    end
  endfunction
endclass

  module tb;
    test t;
    z x;
    initial begin
      t=new();
      x=t.name($urandom_range(67,69),5);
      $display("x = %p", x);
      $display("x = %p", x);
      $display("x = %p", x);
      x=t.name("work",6);
      $display("x = %p", x);
      $display("x = %p", x);
      $display("x = %p", x);
    end
  endmodule
 
//------- add(add(a,b),add(p,q))
	
module tb;
	int a,b,c,d;
  
  function int add(int p,q);
    return (p+q);
  endfunction
  
  int result;
  
  initial begin
    repeat(10) begin
      a = $urandom_range(1,20);
      b = $urandom_range(1,20);
      c = $urandom_range(1,20);
      d = $urandom_range(1,20);
      #1;
      result = add(add(a,b),add(c,d));
      $display("\na:%0d\t|\tb:%0d\t|\tc:%0d\t|\td:%0d\t|\tresult:%0d",a,b,c,d,result);
    end
  end  
endmodule

//--------------------factorical
module tb;
  
  function automatic int fact(input int n);
    if(n==1)
      begin
        return 1;
      end
    else begin
      return n*fact(n-1);
    end
    
  endfunction
  
  int res;
  
  initial begin
    res = fact(3);
    $display(res);
  end
endmodule


//------------------function paramter is function                      

module test;
  int x;
  function int hello();
    $display("this is hello");
    return 10;
  endfunction
  
  function bit hi();
    $display("this is hi");
    return 1;
  endfunction
  
  function int add(input int a, bit b);
    int c;
    c=a+b;
    return c;
  endfunction
  
  initial begin
    x=add(hello(),hi());
    $display("x=%0d",x);
  end
endmodule

//--------calling a task inside a function

module tb;
  int x;
  int y;
  int z;

  task add(input int x,y,output int z);
    begin
    z = x + y;
    $display("x=%0d,y=%0d,z=%0d",x,y,z);
    end
  endtask
  
  function void add1();
    begin
     fork
        add(3,6,z);
      join_none
    end
  endfunction
  
  initial begin
    add1();
  end
endmodule

