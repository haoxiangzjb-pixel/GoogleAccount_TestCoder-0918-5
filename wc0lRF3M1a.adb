with Ada.Text_IO;
with Ada.Integer_Text_IO;
with Ada.Calendar;
with Ada.Delay;

procedure Parallel_Tasks_Demo is
   task type Printer_Task;
   type Task_Access is access Printer_Task;

   task body Printer_Task (ID : Integer := 1) is
   begin
      for I in 1..3 loop
         Ada.Text_IO.Put_Line("Task " & Integer'Image(ID) & " printing message " & Integer'Image(I));
         Ada.Delay.Delay_For(Ada.Duration(0.5)); -- Small delay to see parallel execution
      end loop;
   end Printer_Task;

   -- Create multiple tasks with different IDs
   Task_1 : Printer_Task (1);
   Task_2 : Printer_Task (2);
   Task_3 : Printer_Task (3);

begin
   Ada.Text_IO.Put_Line("Starting parallel tasks...");
   
   -- Wait for tasks to complete
   Ada.Delay.Delay_For(Ada.Duration(2.0));
   
   Ada.Text_IO.Put_Line("All tasks completed.");
end Parallel_Tasks_Demo;