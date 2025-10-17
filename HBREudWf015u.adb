with Ada.Text_IO; use Ada.Text_IO;
with Ada.Numerics.Discrete_Random;

procedure Parallel_Print_Tasks is
   package Random_Int is new Ada.Numerics.Discrete_Random(Integer);
   Gen : Random_Int.Generator;

   -- 定义任务类型
   task type Print_Task is
      entry Start(ID: in Integer);
   end Print_Task;

   -- 任务的具体实现
   task body Print_Task is
      Task_ID : Integer;
      Local_Gen : Random_Int.Generator := Gen; -- 为每个任务创建本地随机数生成器副本
   begin
      accept Start(ID: in Integer) do
         Task_ID := ID;
      end Start;

      -- 模拟一些处理时间
      delay Duration(Random_Int.Random(Local_Gen) mod 1000) / 1000.0;

      for I in 1..3 loop
         Put_Line("Task " & Integer'Image(Task_ID) & " - Message" & Integer'Image(I));
         delay 0.1; -- 稍微延迟以观察并行性
      end loop;
   end Print_Task;

   -- 创建任务实例
   Task1 : Print_Task;
   Task2 : Print_Task;
   Task3 : Print_Task;
   Task4 : Print_Task;
   Task5 : Print_Task;

begin
   Random_Int.Reset(Gen);

   -- 启动任务
   Task1.Start(1);
   Task2.Start(2);
   Task3.Start(3);
   Task4.Start(4);
   Task5.Start(5);

   Put_Line("All tasks started. Waiting for completion...");
   
   -- 主程序等待一段时间以确保任务完成
   delay 2.0;
   
   Put_Line("Program completed.");
end Parallel_Print_Tasks;