
//06-07-20026
//----------
module t1;
  bit[4:0]a=5'b11110;
  logic[5:0]b=6'b1100zx;
  initial begin
    a=b;
    $display("%b",a);
    b=a;
    $display("%b",b);
  end
//----------
module t1;
int a;
int unsigned b;
  initial begin
   a=-20;
    $display("%b",a);
    b=a;
    $display("%b",b);
  end
//---------- 
module t1;
  int a;
  initial begin
    a[31:4]='1;
    $display("%b",a);
    a[31:4]={15{1'b1}};
    $display("%b",a);
  end
//----------packed
module t1;
   bit [3:0]a;
  initial begin
    foreach(a[i])
      begin
        a[i]=$urandom();
        $display("a[%0d]=%0d",i,a[i]);
      end
    $display("%0p",a);
  end
//-------------
module t1;
  bit [3:0]a[3:0];
  initial begin
    foreach(a[i,j])
      begin
        a[i][j]=$urandom();
        $display("a[%0d][%0d]=%0d",i,j,a[i][j]);
      end
    $display("%0p",a);
  end
  
//------------
module t1;
  bit [7:0]a[3:0][2:0];
  initial begin
    foreach(a[i,j,k])
      begin
        a[i][j][k]=$urandom();
        $display("a[%0d][%0d][%0d]=%0d",i,j,k,a[i][j][k]);
      end
    $display("%0p",a);
  end

//--------------
module t1;
  bit [3:0][3:0]a[3:0][2:0];
  initial begin
    foreach(a[i,j,k,l])
      begin
        a[i][j][k][l]=$urandom();
        $display("a[%0d][%0d][%0d][%0d]=%0d",i,j,k,l,a[i][j][k][l]);
      end
    $display("%0p",a);
  end
//------------
//07-07-2026
//---------struct unpacked
module t1;
  struct {
    int a;
    bit [5:0] b;
    logic [7:0] c;} s1;
   initial begin
     s1.a=8;
     s1.b=4;
     s1.c=7;
     $display("%0p",s1);
     $display("%0b,%0b,%0b",s1.a,s1.b,s1.c);
     end
//----------struct packed
module t1;
  struct packed{
    int a;
    bit [5:0] b;
    logic [7:0] c;} s1;
   initial begin
     s1.a=8;
     s1.b=4;
     s1.c=7;
     $display("%0p",s1);
     $display("%0b",s1);
     end
//----------union unpacked
module t1;
  union {
    int a;
    bit [4:0] b;
    logic [6:0] c;} s1;
   initial begin
     s1.a=9;
     s1.b=5;
     s1.c=6;
     $display("%b",s1.a);
     $display("%b",s1.b);
     $display("%b",s1.c);
     s1.a=15;
     $display("%b",s1.a);
     $display("%b",s1.b);
     $display("%b",s1.c);
     end
-----------union unpacked tagged
module t1;
 typedef union tagged {
    int a;
    bit [4:0] b;
    logic [6:0] c;} s;
   initial begin
     s s1;
     s1=tagged a 9;
     s1=tagged b 5;
     s1=tagged c 6;
     $display("%b",s1.a);
     $display("%b",s1.b);
     $display("%b",s1.c);
     s1=tagged a 15;
     $display("%b",s1.a);
     $display("%b",s1.b);
     $display("%b",s1.c);
     end

//--------union packed
module t1;
  union packed{
    int a;
    bit [31:0] b;
    logic [31:0]c;} s1;
   initial begin
     s1.a=9;
     s1.b=5;
     s1.c=6;
     $display("%b",s1.a);
     $display("%b",s1.b);
     $display("%b",s1.c);
     s1.a=15;
     $display("%b",s1.a);
     $display("%b",s1.b);
     $display("%b",s1.c);
     end
//---------typedef struct unpacked
module t1;
  typedef struct{
    int a;
    byte b[4];
    integer c;
    longint d;
    shortint e;} my_struct;
  my_struct s1,s2,s3; 
   initial begin
     s1.a=15;
     s1.b[2]=30;
     s1.c=25;
     s1.d=20;
     s1.e=15;
     $display("%b",s1.a);
     $display("%p",s1.b);
     $display("%b",s1.c);
     $display("%b",s1.d);
     $display("%b",s1.e);
     s2.a=20;
     s2.b[0]=1;
     s2.c=20;
     s2.d=15;
     s2.e=20;
     $display("%b",s2.a);
     $display("%d",s2.b[0]);
     $display("%b",s2.c);
     $display("%b",s2.d);
     $display("%b",s2.e);
     s3.a=20;
     s3.b[0]=15;
     s3.c=20;
     s3.d=15;
     s3.e=20;
     $display("%b",s3.a);
     $display("%p",s3.b);
     $display("%b",s3.c);
     $display("%b",s3.d);
     $display("%b",s3.e);
     end
//-------typedef struct packed
module t1;
  typedef struct packed{
    int a;
    byte b;
    integer c;
    longint d;
    shortint e;} my_struct;
  my_struct s1,s2,s3; 
   initial begin
     s1.a=15;
     s1.b=30;
     s1.c=25;
     s1.d=20;
     s1.e=15;
     $display("%b",s1);
     $display("%b",s2);
     $display("%b",s3);
   end
//------ typedef union unpacked
module t1;
  typedef struct{
    int a;
    byte b[4];
    integer c;
    longint d;
    shortint e;} my_struct;
  my_struct s1,s2,s3; 
   initial begin
     s1.a=15;
     s1.b[2]=30;
     s1.c=25;
     s1.d=20;
     s1.e=15;
     $display("%b",s1.a);
     $display("%p",s1.b);
     $display("%b",s1.c);
     $display("%b",s1.d);
     $display("%b",s1.e);
     s2.a=20;
     s2.b[0]=1;
     s2.c=20;
     s2.d=15;
     s2.e=20;
     $display("%b",s2.a);
     $display("%d",s2.b[0]);
     $display("%b",s2.c);
     $display("%b",s2.d);
     $display("%b",s2.e);
     s3.a=20;
     s3.b[0]=15;
     s3.c=20;
     s3.d=15;
     s3.e=20;
     $display("%b",s3.a);
     $display("%p",s3.b);
     $display("%b",s3.c);
     $display("%b",s3.d);
     $display("%b",s3.e);
     end
//--------typedef union packed
module t1;
  typedef union packed{
    int a;
    logic[31:0]b;
    integer c;
    bit [31:0]e;} my_struct;
  my_struct s1,s2,s3;
   initial begin
     s1.a=16;
     s2.b=35;
     s3.c=40;
     $display("%b",s1);
     $display("%b",s2);
     $display("%b",s3);
     $display("%p",s1,s2,s3);
     $display("%d",s1,s2,s3);
   end
//--------tagged union
module tb;
typedef union tagged{int i;byte b;}u;
u data;
initial begin
  data = tagged i 20;
  $display("%0d",data);
end
endmodule
//----------struct nested
module t1;
  typedef struct {int w;logic[31:0]b;integer c;}s1;
  typedef union{byte a;bit[7:0]b;int c;s1 t;}s2;
  typedef struct{longint a;logic[7:0]c;shortint b;s2 u;}s3;
  typedef struct{int w;logic[31:0]c;integer d;s3 v;}s4;
  typedef struct{byte a;longint b;bit[31:0]c;s4 w;}s5;
  
  s5 s6;
  initial begin
    s6.w.v.u.t.w=8;
    s6.w.v.u.b=7;
    s6.w.v.b=14;
    s6.w.d=20;
    s6.b=40;
    $display("%p",s6);
  end
//------------struct nested different type
module t1;
  typedef struct {int w;logic[31:0]b;integer c;}s1;
  typedef union packed{byte a;bit[7:0]b;}s2;
  typedef struct{longint a;logic[7:0]c;shortint b;}s3;
  typedef union packed{int w;logic[31:0]c;integer d;}s4;
  typedef union{byte a;longint b;bit[31:0]c;}s5;
  typedef struct {s1 a;s2 b;s3 c;s4 d;s5 e;}s6;
  
  s6 s7;
  initial begin
    s7.a.w=8;
    s7.b.a=7;
    s7.c.b=14;
    s7.d.c=20;
    s7.e.a=40;
    $display("%p",s7);
  end
//-----------------------randomization(struct variable)
  module t1;
    typedef struct{
    rand int a;
    rand bit[7:0]b;
    rand logic[15:0]c;
  rand longint d;}my_struct;
  class a;
    rand my_struct s1;
    function void post_randomize();
      $display("a=%d,b=%d,c=%d,d=%d",s1.a,s1.b,s1.c,s1.d);
    endfunction
  endclass
  
    a s2;
    initial begin
    s2=new();
      repeat(5) begin
       s2.randomize();
      end
    end
//-----------$deposit,force,release
module t1;
  bit[7:0]a;
  initial begin
    a=7;
    $display("%d",a);
    #5;
    force a=6;
     $display("%d",a);
    #10;
    release a;
    $display("%d",a);
    #15;
    $deposit(a,5);
    $display("%d",a);
  end
//---08/07/2026
//------------struct packed equal or not 
module tb;
typedef struct packed{
       int a;
       integer b;
  bit [31:0]c;
  logic[31:0]d;}d1;
   d1 exp_p,got_p;
initial begin
  exp_p.a=15;
  exp_p.b=16;
  exp_p.c=17;
  exp_p.d=18;
  exp_p=got_p;
  $display("a=%0d",exp_p.a);
  $display("b=%0d",exp_p.b);
  $display("c=%0d",exp_p.c);
  $display("d=%0d",exp_p.d);

  if(exp_p===got_p)
    $display("done");
  else
    $display("item not done");
end
//------struct packed equal or not
module tb;
typedef union packed{
       int a;
       integer b;
  bit [31:0]c;
  logic[31:0]d;}d1;
   d1 exp_p,got_p;
initial begin
  exp_p.a=15;
  exp_p.b=16;
  exp_p.c=17;
 exp_p.d=18;
  exp_p=got_p;
  $display("a=%0d",exp_p.a);
  $display("b=%0d",exp_p.b);
  $display("c=%0d",exp_p.c);
  $display("d=%0d",exp_p.d);
  if(exp_p===got_p)
    $display("done");
  else
    $display("item not done");
end
//----------------------------0-95,99-4
 module tb;
   bit[7:0]a[100];
   bit[7:0]temp;
   initial begin
     for(int i=0;i<100;i++) begin
       a[i]=i;
   end
     $display("%0p",a);
     for(int i=0;i<10;i++)begin
       for(int j=0;j<5;j++)begin
         temp=a[i*5+j];
         a[i*5+j]=a[99-4+(j-i*5)];
         a[99-4+(j-i*5)]=temp;
       end
     end
     $display("%0p",a);
     for(int i=0;i<100;i++)begin
       for(int j=0;j<2;j++)begin
         temp=a[i*5+j];
         a[i*5+j]=a[5-1+(i*5-j)];
         a[5-1+(i*5-j)]=temp;
       end
     end
     $display("%0p",a);
   end
 endmodule
//---------10/07/2026
//--------------dynamic arrays
module tb;
typedef struct{bit[3:0]a;logic[3:0]b;int c;integer d;longint e;byte f;}my;
  my a1[];
  initial begin
    a1=new[10];
    a1[0].a[1]=1;
    a1[1].b[2]=1;
    a1[2].c=1;
    a1=new[10](a1);
    a1[3].d=1;
    a1[4].e=1;
    $display("%d",a1.size());
    //a1.delete();
    foreach(a1[i])
      $display("a1[%0d]=%0d",i,a1[i]);
  end
//---------dynamic array
int arr[];
initial begin
    arr = new[5];
    foreach(arr[i])
      arr[i] = i+1;

    $display("%d",arr.size());
    $display("%p",arr);
  end
//---------queue array
int q[$];
initial begin
    q.push_back(10);
    q.push_back(20);
    q.push_front(5);
    q.push_front(25);
    $display("%p",q);
    q.pop_front();
    q.pop_back();
    q.insert(1,7);
  $display("%d",q.size());
    q.delete(1);
  $display("%p",q);
 // q.delete();
  end
//----------Associative Array
int aa[int];
  int key;
initial begin
  aa[10]=100;
  aa[20]=200;
  aa[30]=300;
  aa[40]=400;
  aa[50]=500;
    foreach(aa[i])
  $display("aa[%0d]=%0d", i, aa[i]);
  $display("%p",aa.num());
  if(aa.exists(10))
    $display("key");
  else
    $display("no key");
  if(aa.first(key))
    $display("%d",aa[key]);
  if(aa.next(key))
    $display("%d",aa[key]);
  if(aa.last(key))
    $display("%d",aa[key]);
  if(aa.prev(key))
    $display("%d",aa[key]);
  aa.delete(30);
  $display("%P",aa);
  end

//-----------Array manipulation methods
//----------Array locator methods

  int arr[]={0,1,2,3,4,5,6,7,8,9};
  int q1[$];
  initial begin
    //find()
    q1=arr.find with (item>2);
    $display("find() : %p",q1);
    //find_index()
    q1=arr.find_index with (item==2);
    $display("find_index() : %p",q1);
    //find_first()
    q1=arr.find_first with (item<2);
    $display("find_first() : %p",q1);
    //find_first_index()
    q1=arr.find_first_index with (item==2);
    $display("find_first_index():%p",q1);
    //find_last()
    q1=arr.find_last with (item>2);
    $display("find_last():%p",q1);
    //find_last_index()
    q1=arr.find_last_index with (item==2);
    $display("find_last_index():%p",q1);
    //min()
    q1=arr.min;
    $display("min():%p",q1);
    //max()
    q1=arr.max;
    $display("max():%p",q1);
    //unique()
    q1=arr.unique;
    $display("unique():%p",q1);
    //unique_index()
    q1=arr.unique_index();
    $display("unique_index():%p",q1);
  end
  
//--------Array ordering methods
  
  int arr[]={9,0,1,4,2,5,3,7,6,8};
  initial begin
    arr.reverse();
    $display("reverse : %p",arr);
    arr.sort();
    $display("sort : %p", arr);
     arr.rsort();
    $display("rsort : %p",arr);
     arr.shuffle();
    $display("shuffle : %p",arr);
  end
  
//--------Array reduction methods

  int arr[]={1,2,3,4,5,6,7,8,9};
  int q1;
  initial begin
    q1=arr.sum();
    $display("sum :%0d",q1);
    q1=arr.product();
    $display("product :%0d",q1);
    q1=arr.and();
    $display("and :%0d",q1);
    q1=arr.or();
    $display("or :%0d",q1);
    q1=arr.xor();
    $display("xor :%0d",q1);
  end
  
//-------------array mapping method

module test;
  int arr[] = {1,2,3,4};
  int result[];

  initial begin
    result = new[arr.size()];
    foreach (arr[i]) begin
      result[i] = arr[i] * arr[i];
    end
    $display("Original = %p", arr);
    $display("Mapped   = %p", result);
  end
endmodule

//---------[][]
  bit[7:0] a[][];
  initial begin
    a=new[3];
    for(int i=0;i<3;i++)
      a[i]=new[4];
    for(int i=0;i<3;i++)begin
    for(int j=0;j<4;j++)begin
      a[i][j]=i+i+j;
      $display("a[%0d][%0d]=%0d",i,j,a[i][j]);
    end
  end
  end
//---------[][$]
  bit[7:0] a[][$];
  initial begin
    a=new[3];
    for(int j=0;j<2;j++)begin
      a[0].push_back(j*2);
      $display("a[0][%0d]=%0d",j,a[0][j]);
     end
  end
//---------[][string]
  bit[7:0] a[][string];
  string key;
  initial begin
    a=new[5];
    a[0]["hari"]=85;
    a[1]["ram"]=80;
    a[2]["teja"]=75;
    a[3]["ravi"]=70;
    a[4]["vijay"]=65;
    for(int i=0;i<a.size();i++)begin
      if(a[i].first(key)) begin
       do begin
          $display("a[%0d][%s]=%0d",i,key,a[i][key]);
           end
           while(a[i].next(key));
           end
           end
           end
//------------[$][]
  bit[7:0] a[$][];
  bit[7:0] temp[];
  initial begin
    temp=new[4];
    temp[0]=1;
    temp[1]=2;
    temp[2]=3;
    a.push_front(temp);
    $display("%p",a);
    foreach(a[i])
      $display("%p",a[i]);
  end
//------------[$][$]
  bit[7:0]a[$][$];
  bit[7:0]temp[$];
  initial begin
    for(int i=0;i<3;i++) begin
      temp.delete();
      for(int j=0;j<3;j++)
        temp.push_back(i*2+j);
      a.push_back(temp);
    end
    for(int i=0;i<a.size();i++)begin
      for(int j=0;j<a.size();j++)begin
       $display("a[%0d][%0d]=%0d",i,j,a[i][j]);
      end
    end
  end
//------------[$][string]
  bit [7:0] a[$][string];   
  string key;
  initial begin
    a.push_back('{"Ram":90, "Hari":85});
    a.push_back('{"Teja":75, "Ravi":70});
    for (int i = 0; i < a.size(); i++) begin
      foreach (a[i][key]) begin
        $display("a[%0d][%s] = %0d", i, key, a[i][key]);
      end
    end
  end
//-----------------[string][]
  bit [7:0] a[string][];
  string name[3] = '{"Ram","Hari","Teja"};
  initial begin
    a["Ram"]  = new[2];
    a["Hari"] = new[5];
    a["Teja"] = new[3];
  for (int i = 0; i < a["Ram"].size(); i++)
      a["Ram"][i] = i;
  for (int i = 0; i < a["Hari"].size(); i++)
      a["Hari"][i] = i+5 ;
  for (int i = 0; i < a["Teja"].size(); i++)
      a["Teja"][i] = i+20;
  foreach (name[i])
  foreach (a[name[i]][j])
  $display("a[%s][%0d] = %0d",name[i], j, a[name[i]][j]);
  end
//-------------[string][$]
  bit [7:0] a[string][$];
  string key;
   initial begin
    a["Ram"].push_back(10);
    a["Ram"].push_back(20);
    a["Ram"].push_back(30);
    a["Hari"].push_back(40);
    a["Hari"].push_back(50);
    a["Teja"].push_back(60);
    a["Teja"].push_back(70);
    a["Teja"].push_back(80);
    foreach(a[key]) begin
      foreach(a[key][i])
        $display("a[%s][%0d] = %0d",
                 key, i, a[key][i]);
    end
 end
//----------[string][string]
bit [7:0] a[string][string];
  string student;
  string subject;
   initial begin
    a["Ram"]["Math"]     = 90;
    a["Ram"]["Science"]  = 85;
    a["Hari"]["Math"]    = 95;
    a["Hari"]["Science"] = 80;
    a["Teja"]["Math"]    = 75;
      foreach(a[student][subject])
        $display("Student=%s Subject=%s Marks=%0d",
                  student, subject,
                  a[student][subject]);
   end
//--------------[$][$][]
module tb;
  int a[$][$][];
  initial begin
    for(int i=0;i<3;i++) begin
      a.push_back('{});
      for(int j=0;j<2;j++) begin
        a[i].push_back('{});
        foreach(a[k]) begin
          a[i][j]=new[5];
        end
      end
    end
    foreach(a[i,j,k]) begin
      a[i][j][k]=$urandom_range(1,20);
    end
    $display("%p",a);
  end
//------[][][$]
  int a[][][$];
  initial begin
    a=new[3];
    foreach(a[i]) begin
      a[i]=new[3];
      end
    foreach(a[i,j])begin
      for(int k=0;k<5;k++)begin
        a[i][j].push_back($urandom_range(1,20));
    end
    end
    $display("%p",a);
  end
//-----------[][][int]
  int a[][][int];
  initial begin
    a=new[3];
    foreach(a[i]) begin
      a[i]=new[3];
    end
    foreach(a[i,j])begin
      a[i][j][$urandom_range(1,10)]=$urandom_range(1,20);
    end
    $display("%p",a);
  end
//-----------[][$][int]
  int a[][$][int];
  int b;
  initial begin
    a=new[3];
    for(int j=0;j<3;j++) begin
      a[j].push_back('{});
    end
    foreach(a[i,j])begin
      for(int k=0;k<3;k++) begin
      b=$urandom_range(1,10);
        a[i][j][b]=$urandom_range(1,20);
     end
 end
     $display("%p",a);
   end
//----------[][][]
 int a[][][];
  initial begin
    a=new[3];
    foreach(a[i]) begin
      a[i]=new[3];
    end
    foreach(a[i,j])begin
        a[i][j]=new[3];
    end
      foreach(a[i,j,k])begin
        a[i][j][k]=$urandom_range(1,20);
    end
    $display("%p",a);
  end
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
//---------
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
  constraint c1{soft{a>10};}
endclass
module tb;
  a a1;
  initial begin
    a1=new();
    a1.randomize(); //with{a<10;};
    $display("a=%d,b=%d",a1.a,a1.b);
  end
  
    
endmodule
