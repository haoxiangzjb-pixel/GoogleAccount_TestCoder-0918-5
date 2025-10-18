with Ada.Text_IO;
with Ada.Integer_Text_IO;
with Ada.Numerics.Discrete_Random;

procedure Parallel_Message_Task is
   task type Message_Task;
   
   task body Message_Task is
      subtype Message_Range is Integer range 1..5;
      package Random_Messages is new Ada.Numerics.Discrete_Random(Message_Range);
      Gen : Random_Messages.Generator;
      Random_Num : Message_Range;
   begin
      Random_Messages.Reset(Gen);
      Random_Num := Random_Messages.Random(Gen);
      
      case Random_Num is
         when 1 =>
            Ada.Text_IO.Put_Line("Task 1: Hello from parallel task!");
         when 2 =>
            Ada.Text_IO.Put_Line("Task 2: Running in parallel!");
         when 3 =>
            Ada.Text_IO.Put_Line("Task 3: Concurrent execution!");
         when 4 =>
            Ada.Text_IO.Put_Line("Task 4: Multiple tasks running!");
         when 5 =>
            Ada.Text_IO.Put_Line("Task 5: Parallel processing!");
      end case;
   end Message_Task;
   
   -- 创建多个任务实例
   Task_1 : Message_Task;
   Task_2 : Message_Task;
   Task_3 : Message_Task;
begin
   Ada.Text_IO.Put_Line("Main program: Starting parallel tasks...");
   
   -- 主程序等待任务完成
   null; -- 实际上任务会在声明时启动，这里只是让主程序不立即结束
end Parallel_Message_Task;