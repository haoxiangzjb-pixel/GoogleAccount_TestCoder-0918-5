with Ada.Text_IO; use Ada.Text_IO;
with Ada.Integer_Text_IO; use Ada.Integer_Text_IO;
with Ada.Float_Text_IO; use Ada.Float_Text_IO;
with Ada.Numerics.Float_Random; use Ada.Numerics.Float_Random;

procedure Parallel_Messages_Task is
   -- 生成随机数生成器
   Gen : Generator;

   -- 定义任务类型
   task type Message_Task is
      entry Start(ID : in Integer);
   end Message_Task;

   -- 任务实现
   task body Message_Task is
      Task_ID : Integer;
      Delay_Time : Float;
   begin
      accept Start(ID : in Integer) do
         Task_ID := ID;
      end Start;

      -- 生成随机延迟时间
      Delay_Time := Random(Gen) * 2.0; -- 0到2秒之间的随机延迟
      delay Duration(Delay_Time);

      Put_Line("Task " & Integer'Image(Task_ID) & " is printing a message after" & 
               Float'Image(Delay_Time) & " seconds.");
      
      -- 执行一些计算来演示任务工作
      declare
         Result : Integer := 0;
         I : Integer;
      begin
         for I in 1..Task_ID*10 loop
            Result := Result + I;
         end loop;
         Put_Line("Task " & Integer'Image(Task_ID) & " calculation result: " & Integer'Image(Result));
      end;
   end Message_Task;

   -- 创建任务实例
   Task1 : Message_Task;
   Task2 : Message_Task;
   Task3 : Message_Task;
   Task4 : Message_Task;
   Task5 : Message_Task;

begin
   Put_Line("Starting parallel tasks...");
   
   -- 启动任务
   Task1.Start(1);
   Task2.Start(2);
   Task3.Start(3);
   Task4.Start(4);
   Task5.Start(5);
   
   Put_Line("All tasks have been started. Waiting for completion...");
   
   -- 等待任务完成
   delay 3.0;
   
   Put_Line("Main procedure completed.");
end Parallel_Messages_Task;