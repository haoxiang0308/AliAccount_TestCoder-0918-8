with Ada.Text_IO;
with Ada.Integer_Text_IO;
with Ada.Calendar;
with Ada.Calendar.Formatting;
with Ada.Task_Identification;

procedure Parallel_Messages is
   task type Message_Task;
   type Message_Task_Ptr is access Message_Task;

   -- 任务数组，用于并行打印消息
   Tasks : array (1..5) of Message_Task_Ptr;

   task body Message_Task is
      Task_Id : Ada.Task_Identification.Task_Id;
   begin
      -- 获取任务ID
      Task_Id := Ada.Task_Identification.Current_Task;
      for I in 1..3 loop
         Ada.Text_IO.Put_Line("Task " & Ada.Task_Identification.Image(Task_Id) & " - Message " & Integer'Image(I));
         delay 0.5; -- 延迟一段时间以显示并行效果
      end loop;
   end Message_Task;

begin
   -- 创建并启动任务
   for I in Tasks'Range loop
      Tasks(I) := new Message_Task;
   end loop;

   -- 等待所有任务完成
   for I in Tasks'Range loop
      if Tasks(I) /= null then
         delay 0.1; -- 稍微等待确保任务完成
      end if;
   end loop;

   Ada.Text_IO.Put_Line("All tasks completed.");
end Parallel_Messages;