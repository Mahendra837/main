//-------------17-08-26
//-----------------display the real value
class test;
  rand bit [7:0]a;
  real b;
  constraint c1{a inside{[90:100]};}

  function void post_randomize();
    $display("a=%0d",a);
    b=real'(a)/10;
    $display("b=%0f",b);
  endfunction
endclass

module tb;
  test t1;
  initial begin
    repeat(5) begin
  t1=new();
  t1.randomize();
    end
  end
endmodule

//-----------------soft
class top;
  rand int a;
  constraint c1{soft a inside{[50:60]};}
       
  function void post_randomize();
    $display("a=%d",a);
  endfunction
  endclass
 
class test extends top;
  rand int b;
  constraint c1{ soft b inside{[20:30]}; soft a inside {[45:55]};}
  
  function void post_randomize();
    $display("a=%0d,b=%0d",a,b);
  endfunction
endclass
                
  module tb;
    test t1;
    initial begin
      t1=new();
      t1.randomize()with { soft b inside{[31:40]}; soft a inside {[30:40]};};
    end
  endmodule

//----------------------
class test;
  rand bit [1:0] a;

  constraint c1 {
    a inside {[0:3]};
  }

  function void post_randomize();

    $display("a = %b", a);

    if (a == 2'b00)
      $display("a = %b, a == 0", a);

    else if (a == 2'b01)
      $display("a = %b, a == 1", a);

    else if (a == 2'b10)
      $display("a = %b, a == x", a);

    else if (a == 2'b11)
      $display("a = %b, a == z", a);

    else
      $display("failed");

  endfunction

endclass


module tb;

  test t1;

  initial begin
    t1 = new();
   repeat (10)
      t1.randomize();
  end
endmodule

//----------rand_mode,constraint_mode
class test;
  rand int a;
  constraint c1{a inside {[10:20]};}
endclass

module tb;
  test t1;
  initial begin
    t1=new();
    t1.a.rand_mode(0);
    t1.c1.constraint_mode(0);
    t1.randomize() with {a inside {[21:30]};};
    $display("a=%0d",t1.a);
    t1.a.rand_mode(1);
    t1.c1.constraint_mode(0);
    t1.randomize() with {a inside {[21:30]};};
    $display("a=%0d",t1.a);
    t1.a.rand_mode(0);
    t1.c1.constraint_mode(1);
    t1.randomize() with {a inside {[21:30]};};
    $display("a=%0d",t1.a);
    end
    endmodule                        
 
//----------dist :=,:/
class test;
  rand int a;
  constraint c1{a dist{[10:15]:=5,[21:25]:/5};}
  
  function void post_randomize();
    $display("a=%0d",a);
  endfunction
endclass

module tb;
  test t1;
  initial begin
    t1=new();
    repeat(10)
    t1.randomize();
  end
endmodule
   
//-----------unique
class test;
  rand int a;
  rand int b;
  constraint c1{ a inside{[1:10]};b inside {[1:10]}; unique{a,b};}
  
  function void post_randomize();
    $display("a=%0d,b=%0d",a,b);
  endfunction
endclass

module tb;
  test t1;
  initial begin
    t1=new();
    repeat(5)
    t1.randomize();
  end
endmodule
 
//--------------without unique keyword using dynamic
class test;
  rand int a[];
  constraint c1{a.size==10;}
  constraint c2{foreach (a[i])
    a[i] inside{[1:10]};}
  constraint c3{foreach (a[i])
                 foreach (a[j])
                   if(i !=j)
                  a[i] != a[j];}
    function void post_randomize();
       foreach (a[i])
      $display("a[%0d] = %0d", i, a[i]);
    endfunction
   endclass
         
   module tb;
     test t1;
     initial begin
       t1=new();
       t1.randomize();
     end
   endmodule

//------------without unique keyword using queue
class test;
 
  rand int a;
  int q[$];

  constraint c1 {
    a inside {[1:10]};
  }

  function void post_randomize();

    if (!(a inside {q}))begin
      q.push_back(a);
      $display("a=%0d",a);
      $display("q=%p",q);
     end
     else
       begin
      $display("Duplicate value = %0d", a);
       end
  endfunction

endclass
module tb;
  test t1;
  initial begin
    t1=new();
    repeat(10)
    t1.randomize();
     $display("Final Queue = %p", t1.q);
    $display("Queue Size  = %0d",t1.q.size());
  end
endmodule

//----------conditional constraint -if/else
class test;
  rand bit[1:0] a;
  rand int b;
  constraint c1{if(a==2'b00)
                   b inside {[1:10]};
                else if(a==2'b01)
                  b inside {[11:20]};
                else if(a==2'b10)
                  b inside {[21:30]};
                else
                  b inside {[31:40]};}          
  function void post_randomize();
    $display("a=%0d,b=%0d",a,b);
  endfunction
endclass
module tb;
  test t1;
  initial begin
    t1=new();
    repeat(10)
    t1.randomize();
  end
endmodule

//---conditional constraint - implication ->
class test;
  rand bit[1:0] a;
  rand int b;
  constraint c1{
(a==2'b00) -> b inside {[1:10]};
(a==2'b01) -> b inside {[11:20]};
(a==2'b10) -> b inside {[21:30]};
(a==2'b11) -> b inside {[31:40]};}          
  function void post_randomize();
    $display("a=%0d,b=%0d",a,b);
  endfunction
endclass
module tb;
  test t1;
  initial begin
    t1=new();
    repeat(10)
    t1.randomize();
  end
endmodule

//----------iteration constraint
1,2,3,2,3,2,3
class test;
  rand int a[7];
  constraint c1{a[0]==1;}
  constraint c2{
 	foreach (a[i]){
      if (i >= 1) {
        a[i] == ((i % 2 == 1) ? 2 : 3);
      }
    }
  }
                     
   function void post_randomize();
      foreach(a[i])
        $display("a[%0d]=%0d",i,a[i]);          
   endfunction
  endclass
                
  module tb;
    test t1;
    initial begin
      t1=new();
      t1.randomize();
    end
  endmodule

//--------slove before
class test;

  rand int a;
  rand int b;

  constraint c1 {
    a inside {[1:5]};
    b inside {[10:20]};
    solve a before b;}
  
  function void post_randomize();
    $display("a=%0d,b=%0d",a,b);
  endfunction
  
endclass
  
module tb;
  test t1;
  initial begin
    t1=new();
    t1.randomize();
  end
endmodule
