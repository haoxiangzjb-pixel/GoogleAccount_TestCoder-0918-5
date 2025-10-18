with Ada.Text_IO; use Ada.Text_IO;
with Ada.Integer_Text_IO;
with Ada.Float_Text_IO;
with Ada.Numerics.Float_Random;
with Ada.Calendar;
with Ada.Calendar.Formatting;

procedure Parallel_Tasks_ABC123 is

   -- 定义一个任务类型，用于并行打印消息
   task type Worker_Task is
      entry Start(Id : in Integer);
   end Worker_Task;

   -- 任务类型的实现
   task body Worker_Task is
      Task_Id : Integer;
      Seed : Float;
      Wait_Time : Float;
   begin
      accept Start(Id : in Integer) do
         Task_Id := Id;
      end Start;

      -- 生成一个随机等待时间，以创建不同的执行时间
      Seed := Ada.Numerics.Float_Random.Random(Ada.Numerics.Float_Random.Default_Generator);
      Wait_Time := 0.5 + Seed * 2.0; -- 0.5到2.5秒之间的随机时间

      delay Wait_Time;

      Put_Line("Task " & Integer'Image(Task_Id) & " is printing a message after" & 
               Float'Image(Wait_Time) & " seconds.");
      
      -- 打印当前时间
      declare
         Current_Time : Ada.Calendar.Time := Ada.Calendar.Clock;
      begin
         Put_Line("Task " & Integer'Image(Task_Id) & " completed at: " & 
                  Ada.Calendar.Formatting.Image(Current_Time));
      end;
   end Worker_Task;

   -- 声明任务实例
   Task1 : Worker_Task;
   Task2 : Worker_Task;
   Task3 : Worker_Task;

begin
   Put_Line("Starting parallel tasks...");
   
   -- 启动任务
   Task1.Start(1);
   Task2.Start(2);
   Task3.Start(3);
   
   Put_Line("All tasks have been started. Waiting for completion...");
   
   -- 等待一段时间以确保所有任务完成
   delay 4.0;
   
   Put_Line("Main procedure completed.");
end Parallel_Tasks_ABC123;