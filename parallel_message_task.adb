with Ada.Text_IO;
with Ada.Integer_Text_IO;
with Ada.Numerics.Discrete_Random;

procedure Parallel_Message_Task is
   package Random_Numbers is new Ada.Numerics.Discrete_Random(Integer);
   use Random_Numbers;
   
   -- 任务类型定义
   task type Message_Task is
      entry Start(Msg : String; Task_Id : Integer);
   end Message_Task;

   -- 任务实现
   task body Message_Task is
      My_Msg : String(1..100);
      My_Msg_Len : Natural;
      My_Id : Integer;
      Gen : Generator;
   begin
      accept Start(Msg : String; Task_Id : Integer) do
         My_Msg_Len := Msg'Length;
         My_Msg(1..My_Msg_Len) := Msg;
         My_Id := Task_Id;
      end Start;
      
      -- 生成随机延迟
      Reset(Gen);
      delay Duration(Random(Gen) mod 5);  -- 随机延迟0-4秒
      
      -- 打印消息
      Ada.Text_IO.Put_Line("Task " & Integer'Image(My_Id) & ": " & My_Msg(1..My_Msg_Len));
   end Message_Task;

   -- 创建任务实例
   Task1 : Message_Task;
   Task2 : Message_Task;
   Task3 : Message_Task;
begin
   -- 启动任务
   Task1.Start("Hello from Task 1!", 1);
   Task2.Start("Hello from Task 2!", 2);
   Task3.Start("Hello from Task 3!", 3);
   
   Ada.Text_IO.Put_Line("All tasks started.");
   
   -- 等待所有任务完成（通过延迟确保任务完成）
   delay 6.0;
   
   Ada.Text_IO.Put_Line("Program completed.");
end Parallel_Message_Task;