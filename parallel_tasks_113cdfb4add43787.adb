with Ada.Text_IO; use Ada.Text_IO;
with Ada.Integer_Text_IO;

procedure parallel_tasks_113cdfb4add43787 is

   task type Printer_Task;
   array_of_tasks : array (1..3) of Printer_Task; -- 创建3个并行任务

   task body Printer_Task is
      task_id : Integer := Printer_Task'Identity;
   begin
      Put_Line("Task " & Integer'Image(task_id) & " is printing a message in parallel.");
      delay 0.5; -- 模拟一些处理时间
      Put_Line("Task " & Integer'Image(task_id) & " has completed its message.");
   end Printer_Task;

begin
   Put_Line("Main program started.");
   Put_Line("Creating parallel tasks to print messages...");
   
   -- 主程序等待任务完成
   for i in array_of_tasks'Range loop
      null; -- 等待所有任务完成
   end loop;
   
   Put_Line("All parallel tasks have finished.");
   Put_Line("Main program ending.");
end parallel_tasks_113cdfb4add43787;