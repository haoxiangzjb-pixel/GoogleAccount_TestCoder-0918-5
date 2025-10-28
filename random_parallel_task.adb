with Ada.Text_IO; use Ada.Text_IO;
with Ada.Integer_Text_IO; use Ada.Integer_Text_IO;
with Ada.Calendar; 
use Ada.Calendar;

procedure Random_Parallel_Task is
   task type Printer_Task is
      entry Start(Msg : in String; ID : in Integer);
   end Printer_Task;

   task body Printer_Task is
      Message : String(1..200);
      Length  : Natural;
      Task_ID : Integer;
      Start_Time : Time;
      End_Time   : Time;
   begin
      accept Start(Msg : in String; ID : in Integer) do
         Message(1..Msg'Length) := Msg;
         Length := Msg'Length;
         Task_ID := ID;
      end Start;

      Start_Time := Clock;
      Put_Line("Task" & Integer'Image(Task_ID) & " started, printing: " & 
               Message(1..Length));
      
      -- 模拟一些工作
      delay Duration(Task_ID) * 0.2;
      
      End_Time := Clock;
      Put_Line("Task" & Integer'Image(Task_ID) & " finished, elapsed time: " & 
               Duration'Image(End_Time - Start_Time) & " seconds");
   end Printer_Task;

   T1 : Printer_Task;
   T2 : Printer_Task;
   T3 : Printer_Task;
   T4 : Printer_Task;

begin
   Put_Line("Main program starting parallel tasks...");
   
   T1.Start("Hello from Task 1!", 1);
   T2.Start("Greetings from Task 2!", 2);
   T3.Start("Message from Task 3 here!", 3);
   T4.Start("Task 4 reporting for duty!", 4);
   
   Put_Line("All tasks initiated. Main program will wait briefly...");
   delay 2.0;
   
   Put_Line("Main program terminating.");
end Random_Parallel_Task;