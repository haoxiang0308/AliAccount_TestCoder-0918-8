with Ada.Text_IO;
with Ada.Integer_Text_IO;
with Ada.Numerics.Discrete_Random;

procedure parallel_message_task is
   package Random_Int is new Ada.Numerics.Discrete_Random(Integer);
   use Random_Int;
   
   seed: Random_Int.Generator;
   
   -- 定义任务类型
   task type Message_Task is
      entry Start(ID: in Integer);
   end Message_Task;

   -- 任务实现
   task body Message_Task is
      task_id: Integer;
      local_seed: Random_Int.Generator;
   begin
      accept Start(ID: in Integer) do
         task_id := ID;
      end Start;
      
      -- 为每个任务生成独立的随机数种子
      Random_Int.Reset(local_seed);
      
      for i in 1..3 loop
         -- 生成随机延迟以演示并行性
         declare
            delay_time: Integer := 100 + Random_Int.Random(seed) mod 500; -- 100-599毫秒
         begin
            Ada.Text_IO.Put_Line("Task " & Integer'Image(task_id) & 
                                " - Message " & Integer'Image(i) & 
                                " (with" & Integer'Image(delay_time) & "ms delay)");
         end;
         
         -- 简单延迟循环模拟工作
         for j in 1..delay_time*10000 loop
            null; -- 空操作模拟延迟
         end loop;
      end loop;
      
      Ada.Text_IO.Put_Line("Task " & Integer'Image(task_id) & " completed.");
   end Message_Task;
   
   -- 创建任务实例
   task1: Message_Task;
   task2: Message_Task;
   task3: Message_Task;

begin
   -- 启动任务
   task1.Start(1);
   task2.Start(2);
   task3.Start(3);
   
   Ada.Text_IO.Put_Line("All tasks started. Waiting for completion...");
   
   -- 等待任务自然完成
   delay 5.0; -- 延迟5秒以确保所有任务完成
   
   Ada.Text_IO.Put_Line("Main procedure ending.");
end parallel_message_task;