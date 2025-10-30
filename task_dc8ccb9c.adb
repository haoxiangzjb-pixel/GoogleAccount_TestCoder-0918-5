with Ada.Text_IO; use Ada.Text_IO;
with Ada.Numerics.Discrete_Random;

procedure Parallel_Tasks is
   package Random_Task is new Ada.Numerics.Discrete_Random(Integer);
   use Random_Task;
   
   -- 定义任务类型
   task type Worker_Task is
      entry Start(Id : in Integer);
   end Worker_Task;

   -- 实现任务类型
   task body Worker_Task is
      My_Id : Integer;
      Gen : Generator;
   begin
      accept Start(Id : in Integer) do
         My_Id := Id;
      end Start;
      
      -- 生成随机延迟以显示并行性
      Reset(Gen);
      delay Duration(Random(Gen) * 0.5); -- 随机延迟0-0.5秒
      
      Put_Line("Task " & Integer'Image(My_Id) & " is printing a message!");
      
      -- 再次延迟并打印另一条消息
      delay Duration(Random(Gen) * 0.3);
      Put_Line("Task " & Integer'Image(My_Id) & " finished its work.");
   end Worker_Task;
   
   -- 声明一些任务实例
   Task1 : Worker_Task;
   Task2 : Worker_Task;
   Task3 : Worker_Task;
   Task4 : Worker_Task;
   Task5 : Worker_Task;

begin
   Put_Line("Starting parallel tasks...");
   
   -- 启动任务
   Task1.Start(1);
   Task2.Start(2);
   Task3.Start(3);
   Task4.Start(4);
   Task5.Start(5);
   
   Put_Line("All tasks started. Waiting for completion...");
   
   -- 等待所有任务完成
   null; -- 任务会在完成时自动结束
   
   Put_Line("Main procedure completed.");
end Parallel_Tasks;