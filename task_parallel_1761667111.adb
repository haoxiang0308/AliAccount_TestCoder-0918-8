with Ada.Text_IO;
with Ada.Task_Identification;

procedure Parallel_Messages is

   task type Message_Task;

   task body Message_Task is
      Task_Id : Ada.Task_Identification.Task_Id;
   begin
      Task_Id := Ada.Task_Identification.Current_Task;
      for I in 1..5 loop
         Ada.Text_IO.Put_Line("Task " & 
           Ada.Task_Identification.Image(Task_Id) & 
           " - Message " & Integer'Image(I));
         delay 0.1; -- 稍微延迟以允许其他任务运行
      end loop;
   end Message_Task;

   -- 创建多个任务实例
   Task1 : Message_Task;
   Task2 : Message_Task;
   Task3 : Message_Task;

begin
   Ada.Text_IO.Put_Line("Starting parallel tasks...");
   
   -- 等待所有任务完成
   null; -- 任务在程序结束时会自动完成
   
   Ada.Text_IO.Put_Line("All tasks completed.");
end Parallel_Messages;