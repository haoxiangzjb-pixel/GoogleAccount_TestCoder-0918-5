with Ada.Text_IO;
with Ada.Integer_Text_IO;
with Ada.Numerics.Discrete_Random;

procedure Parallel_Tasks is
   package Random_Int is new Ada.Numerics.Discrete_Random(Integer);
   use Random_Int;
   
   Gen: Random_Int.Generator;

   task type Worker_Task (Id: Integer);
   task body Worker_Task is
      package Random_Int is new Ada.Numerics.Discrete_Random(Integer);
      use Random_Int;
      Local_Gen: Random_Int.Generator;
      Delay_Time: Integer;
   begin
      Reset(Local_Gen); -- Initialize local random number generator
      Delay_Time := Random(Local_Gen) mod 5 + 1; -- Random delay between 1-5 seconds
      
      for I in 1..5 loop
         Ada.Text_IO.Put_Line("Task " & Integer'Image(Id) & " - Message " & Integer'Image(I));
         delay Duration(Delay_Time); -- Random delay before next message
      end loop;
      
      Ada.Text_IO.Put_Line("Task " & Integer'Image(Id) & " completed.");
   exception
      when others =>
         Ada.Text_IO.Put_Line("Task " & Integer'Image(Id) & " encountered an error.");
   end Worker_Task;

   T1: Worker_Task (Id => 1);
   T2: Worker_Task (Id => 2);
   T3: Worker_Task (Id => 3);

begin
   Reset(Gen); -- Initialize random number generator
   
   Ada.Text_IO.Put_Line("Starting parallel tasks...");
   
   -- Wait for tasks to complete
   null; -- In real implementation, you might want to add a delay or synchronization mechanism
end Parallel_Tasks;