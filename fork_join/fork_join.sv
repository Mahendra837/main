//-----------------4/08/2026
//------------fork_join
module test;
  initial begin
    fork
      begin:t1
      #5
      $display("time=%0d,thread 1",$time);
        
      end
        
      begin:t2
       #10
       $display("time=%0d,thread 2",$time);
      end
      
      begin:t3
       disable t3;
      #15
        $display("time=%0d,thread 3",$time);
        
      end
    join
  end
endmodule

//--------------fork_join_any
module test;
  initial begin
    fork
      begin:t1
    disable t2;
      #5
    $display("time=%0d,thread 1",$time);
      end
        
      begin:t2
       #10
        $display("time=%0d,thread 2",$time);
        
      end
      
      begin:t3
      #15
        $display("time=%0d,thread 3",$time);
       end
    join_any
   disable t1;
  end
endmodule

//--------------fork_join_none
module test;
  initial begin
    fork
      begin:t1
      #50
      $display("time=%0d,thread 1",$time);
      end
        
      begin:t2
      #10
        $display("time=%0d,thread 2",$time);
      end
      
      begin:t3
       #15
        $display("time=%0d,thread 3",$time);
       end
    disable t1;
    disable t2;
    disable t3;
     join_none
    $display("1");
  end
endmodule

//---------------fork_join - disable fork thread
 module test;
  initial begin
    fork
      fork:t1
      #5
      $display("time=%0d,thread 1",$time);
      disable t2;
      join
        
      fork:t2
       #10
       $display("time=%0d,thread 2",$time);
      join
      
      fork:t3
       disable t3;
      #15
       $display("time=%0d,thread 3",$time);
      join
    join
  end
endmodule     

//--------------fork_join_any  disable fork thread
 module test;
  initial begin
    fork
      fork:t1
     disable t1;
      #5
        $display("time=%0d,thread 1",$time);
      join_any
        
      fork:t2
       #10
       $display("time=%0d,thread 2",$time);
      join_any
      
      fork:t3
       disable t3;
      #15
       $display("time=%0d,thread 3",$time);
      join_any
    join_any
   // disable fork;
  end
endmodule     
        
//--------fork_join_none  disable fork thread
module test;
  initial begin
    fork
      fork:t1
     disable t1;
      #5
        $display("time=%0d,thread 1",$time);
      join_none
        
      fork:t2
       #10
       $display("time=%0d,thread 2",$time);
      join_none
      
      fork:t3
       disable t3;
      #15
       $display("time=%0d,thread 3",$time);
      join_none
    join_none
    disable fork;
  end
endmodule     

//----------fork_join_any using wait fork
module test;
  initial begin
    fork
      begin:t1
      #5
    $display("time=%0d,thread 1",$time);
      end
        
      begin:t2
       #10
        $display("time=%0d,thread 2",$time);       
      end
      
      begin:t3
      #15
        $display("time=%0d,thread 3",$time);
       end
    join_any
    wait fork;
      $display("all thread");
  end
endmodule
 
//---------------fork_join_none using wait fork
module test;
  initial begin
    fork
      fork:t1
        $display("time=%0d,thread 1",$time);
      join_none
        
      fork:t2
       $display("time=%0d,thread 2",$time);
      join_none
     
      fork:t3
       $display("time=%0d,thread 3",$time);
      join_none
    join_none
    wait fork;
    $display("all thread");
  end
endmodule     
        
        
//------------------------fork join using forloop      
module test;
  
  initial begin
    fork
      
    fork
      #10 
      $display("time:%0t,theard 1",$time);
    join
    
    fork
       for(int i=0;i<4;i++)
        begin
          #15 $display("time:%0t,i=%0d",$time,i);
        end
    join
     
    fork
      for(int j=0;j<4;j++)
        begin
         #5 $display("time:%0t,j=%0d",$time,j);
        end
    join
      
    join_none
    $display("hello");
    
  end
endmodule

//--------------- fork join_none using forloop
module test;
  initial begin
    for(int i=0;i<4;i++)
      begin
        
        fork
        $display("time=%0d,i=%0d",$time,i);
        join_none
        
    fork
      automatic int j = i;
      begin
      #5
      $display("time=%0d,j=%0d",$time,j);
      end
    join_none
  
      end
    
  end
endmodule


//-----------------5/08/2026
//-------------tree diagram fork join
module test;
  initial begin
    
    fork
      #35
      $display("time=%0d,1",$time);
      
      fork
        #10
        $display("time=%0d,1.1",$time);
        begin
          #20
          $display("time=%0d,1.2.1",$time);
        end
        begin
          #30
          $display("time=%0d,1.2.2",$time);
          #40
          $display("time=%0d,1.2.2.1",$time);
        end
        begin
          #5
          $display("time=%0d,1.2.3",$time);
        end  
      join
      
      fork
        #5
        $display("time=%0d,2.1",$time);
        #20
        $display("time=%0d,2.2",$time);
      join
      
      fork
        #50
        $display("time=%0d,3.1",$time);
        begin
          #10
          $display("time=%0d,3.2.1",$time);
          #15
          $display("time=%0d,3.2.2",$time);
        end
      join
      
      fork
        #25
        $display("time=%0d,4.1",$time);
      join
      
      fork
        #50
        $display("time=%0d,5.1",$time);
        fork
          #20
          $display("time=%0d,5.2.1",$time);
          #10
          $display("time=%0d,5.2.2",$time);
          begin
            #30
            $display("time=%0d,5.2.2.1",$time);
            #35
            $display("time=%0d,5.2.2.2",$time);
          end
        join
      join
    join
  end
endmodule

//---------------always types using fork join
//---------------always_ff
module dut();
  reg [3:0] in=4'b0101;
  bit clk=1;
  
  always_ff @(posedge clk)begin
    fork
      $display("time=%0d,in=%0d",$time,in);
      $display("time=%0d,statement-1",$time);
    join_any
    $display("hello");
  end
//  always #5 clk = ~clk;
//   initial begin
//     in = 9;
//     #1;
//     $display("time=%0d,in=%0d",in,$time);
//     in = 7;
//     $display("time=%0d,in=%0d",in,$time);
//   end
  
  initial begin
//$dumpfile("dump.vcd"); $dumpvars;
    #50 $finish();
  end
endmodule

//--------------always_latch
module test;
  int a,b;

  always_latch begin
    fork
      begin
        a = $urandom_range(1,10);
        $display("time=%0t,a=%0d",$time,a);
      end

      begin
        #5;
        b = $urandom_range(10,20);
        $display("time=%0t,b=%0d",$time,b);
      end
    join_none
    wait fork;
    $display("hello");
  end
endmodule

//--------------always
module test;
  int a,b;

  always begin
    fork
      begin
        a = $urandom_range(1,10);
        $display("time=%0t,a=%0d",$time,a);
      end

      begin
        #5
        b = $urandom_range(10,20);
        $display("time=%0t,b=%0d",$time,b);
      end
    join
    $display("hello");
    $finish;
  end
endmodule

//------------Without wait-fork, change the behaviour of join_any to join_none

module tb;
  
  initial begin
    fork 
      begin:A
        #1 $display($time,"\tA");
      end:A
      disable fork;
    join_any
      $display("\tOutside fork");
  end
endmodule

//------------ join to join_any

module tb;
  initial begin
    fork
      	begin:p1
          #10 $display($time,"\tA");
        end:p1
      begin
        $display($time,"\tB");
        disable p1;
      end
    join
    $display("exists child");
  end
endmodule

//-------- from join_none to join using semaphore

module tb;
  semaphore smp = new(0);
  
  initial begin
    fork 
      begin
        smp.put(1);
        $display("1");
      end
      begin
        smp.put(2);
        $display("2");
      end
    join_none
    smp.get(2);
    //smp.try_get(2);
    $display("Outside");
  end
endmodule

//----------- from join_none to join using event

module tb;
event e1,e2,e3;
  
  initial begin
    fork 
      begin
        $display("1");
        ->e1;
        fork
          #10 $display("1-1");
          ->e2;
        join
      end
      begin
        @e2;
       #20 $display("2");
        ->e3;
      end
    join_none
    @(e3);
    $display("Outside");
  end
endmodule



//-------------process
 module test;
   int a=0;
   int b=0;
   process p1,p2;
   initial begin
     fork:f1
       //tread1
       begin
         wait(p2 != null);
         p2.await();
        p1=process::self();
        a++;
         #1;
         p1.suspend();
         $display("%S",p1.status());
        $display("a=%0D",a);
       end
      
       //tread2
      
       begin
         b++;
         p2=process::self();
         $display("b=%0d",b);
       end
      
       //tread2
      
       begin
         #5;
         p1.await();
         $display("a+b=%0d",a+b);
       end
      
     join_any
     wait(p1 != null)
     p1.resume();
     $display("after fork process");
   
   end
   endmodule
  















