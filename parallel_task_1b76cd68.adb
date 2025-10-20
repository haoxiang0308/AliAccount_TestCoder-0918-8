with Ada.Text_IO; use Ada.Text_IO;
with Ada.Integer_Text_IO;
with Ada.Float_Text_IO;
with Ada.Numerics.Float_Random;

procedure Parallel_Message_Task is
   package Random_Generator is new Ada.Numerics.Float_Random;
   use Random_Generator;
   
   Gen : Generator;
   
   -- Protected object to provide unique IDs to tasks
   protected Unique_Id_Manager is
      function Get_Unique_Id return Integer;
   private
      Current_Id : Integer := 1;
   end Unique_Id_Manager;
   
   protected body Unique_Id_Manager is
      function Get_Unique_Id return Integer is
         Temp_Id : Integer;
      begin
         Temp_Id := Current_Id;
         Current_Id := Current_Id + 1;
         return Temp_Id;
      end Get_Unique_Id;
   end Unique_Id_Manager;
   
   task type Message_Task;
   
   task body Message_Task is
      Task_Id : Integer;
      Rand_Delay : Float;
   begin
      Task_Id := Unique_Id_Manager.Get_Unique_Id;
      
      Reset(Gen);
      Rand_Delay := Random(Gen) * 3.0; -- Random delay up to 3 seconds
      
      delay Rand_Delay;
      
      Put_Line("Task #" & Integer'Image(Task_Id) & " is printing a message with random delay of" & 
               Float'Image(Rand_Delay) & " seconds.");
   end Message_Task;
   
   -- Create multiple tasks
   Task1 : Message_Task;
   Task2 : Message_Task;
   Task3 : Message_Task;
   Task4 : Message_Task;
   Task5 : Message_Task;

begin
   Put_Line("Starting parallel message tasks...");
   
   -- Main task waits for all tasks to complete
   delay 5.0; -- Wait for all tasks to finish
   Put_Line("All tasks completed.");
end Parallel_Message_Task;