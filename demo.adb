-- Demo program showing how to use the generic list package
with Generic_List;
with Ada.Text_IO; use Ada.Text_IO;

procedure Demo is
    -- Instantiate the generic list for integers
    package Integer_Lists is new Generic_List(Integer);
    use Integer_Lists;
    
    My_List : List;
begin
    -- Create a new list
    My_List := Create;
    
    Put_Line("Created empty list");
    Put_Line("Is empty: " & Boolean'Image(Is_Empty(My_List)));
    Put_Line("Length: " & Natural'Image(Length(My_List)));
    
    -- Add some elements
    Add(10, My_List);
    Add(20, My_List);
    Add(30, My_List);
    
    Put_Line("Added 3 elements");
    Put_Line("Length: " & Natural'Image(Length(My_List)));
    Put_Line("First element: " & Integer'Image(Get(My_List, 1)));
    Put_Line("Second element: " & Integer'Image(Get(My_List, 2)));
    Put_Line("Third element: " & Integer'Image(Get(My_List, 3)));
    
    -- Remove an element
    Remove(My_List, 2); -- Remove the second element (20)
    Put_Line("Removed element at position 2");
    Put_Line("Length: " & Natural'Image(Length(My_List)));
    Put_Line("First element: " & Integer'Image(Get(My_List, 1)));
    Put_Line("Second element: " & Integer'Image(Get(My_List, 2)));
    
    -- Clear the list
    Clear(My_List);
    Put_Line("Cleared the list");
    Put_Line("Is empty: " & Boolean'Image(Is_Empty(My_List)));
    
    Put_Line("Demo completed successfully!");
end Demo;