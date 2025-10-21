with Ada.Text_IO;
with Ada.Integer_Text_IO;
with Ada.Numerics.Discrete_Random;

procedure Parallel_Messages is
   task type Message_Task;
   type Message_Task_Ptr is access Message_Task;

   -- 随机数生成器用于创建随机消息ID
   subtype Message_ID_Range is Integer range 1..100;
   package Random_IDs is new Ada.Numerics.Discrete_Random (Message_ID_Range);
   use Random_IDs;
   Gen : Generator;

   task body Message_Task is
      Local_ID : Integer;
   begin
      -- 生成随机ID
      Local_ID := Random(Gen);
      
      -- 打印消息
      Ada.Text_IO.Put_Line("Task " & Integer'Image(Local_ID) & " is running and printing a message in parallel!");
      
      -- 等待一小段时间以展示并行性
      delay 0.5;
      
      Ada.Text_IO.Put_Line("Task " & Integer'Image(Local_ID) & " has completed its work.");
   end Message_Task;

   -- 创建任务数组
   Num_Tasks : constant Integer := 5;
   Tasks : array(1..Num_Tasks) of Message_Task_Ptr;

begin
   Reset(Gen); -- 初始化随机数生成器
   
   -- 创建并启动任务
   for I in 1..Num_Tasks loop
      Tasks(I) := new Message_Task;
   end loop;

   -- 等待所有任务完成
   for I in 1..Num_Tasks loop
      if Tasks(I) /= null then
         delay 0.1; -- 稍微延迟以确保任务开始执行
      end if;
   end loop;

   Ada.Text_IO.Put_Line("All tasks have been initiated and the main procedure continues.");
end Parallel_Messages;