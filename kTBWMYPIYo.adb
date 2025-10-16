with Ada.Text_IO; use Ada.Text_IO;
with Ada.Numerics.Float_Random; use Ada.Numerics.Float_Random;
with Ada.Calendar; use Ada.Calendar;

procedure Parallel_Messages is
   -- 生成随机数生成器
   Gen : Generator;

   task type Message_Task;
   
   task body Message_Task is
      Random_Delay : Duration;
      Task_Id : constant Integer := Integer(Ada.Numerics.Float_Random.Random(Gen) * 1000.0);
   begin
      -- 生成随机延迟，使任务在不同时间打印消息
      Random_Delay := Duration(Ada.Numerics.Float_Random.Random(Gen) * 3.0);
      
      delay Random_Delay;
      
      Put_Line("Task " & Integer'Image(Task_Id) & " is printing a message!");
   end Message_Task;

   -- 创建多个任务实例
   Task1 : Message_Task;
   Task2 : Message_Task;
   Task3 : Message_Task;
   Task4 : Message_Task;
   Task5 : Message_Task;

begin
   Reset(Gen);  -- 初始化随机数生成器
   
   Put_Line("Starting parallel tasks...");
   
   -- 主任务等待所有子任务完成
   null; -- 所有任务都是独立的，程序将在所有任务完成后结束
end Parallel_Messages;