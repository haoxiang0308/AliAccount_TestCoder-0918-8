with List_Package;
with Ada.Text_IO; use Ada.Text_IO;

procedure Example is
    package Integer_Lists is new List_Package(Integer);
    use Integer_Lists;
    
    My_List : List;
    Value   : Integer;
begin
    -- Create a new list
    My_List := Create;
    
    -- Check if the list is empty
    Put_Line("Is list empty? " & Boolean'Image(Is_Empty(My_List)));
    
    -- Add some items to the list
    Append(My_List, 10);
    Append(My_List, 20);
    Append(My_List, 30);
    
    -- Print the length of the list
    Put_Line("Length of list: " & Integer'Image(Length(My_List)));
    
    -- Get and print items from the list
    for I in 1 .. Length(My_List) loop
        Value := Get(My_List, I);
        Put_Line("Item at index " & Integer'Image(I) & ": " & Integer'Image(Value));
    end loop;
    
    -- Modify an item
    Set(My_List, 2, 25);
    Put_Line("After changing index 2 to 25:");
    Value := Get(My_List, 2);
    Put_Line("Item at index 2: " & Integer'Image(Value));
    
    -- Remove an item
    Remove(My_List, 1);
    Put_Line("After removing item at index 1, length: " & Integer'Image(Length(My_List)));
    
    -- Print remaining items
    for I in 1 .. Length(My_List) loop
        Value := Get(My_List, I);
        Put_Line("Item at index " & Integer'Image(I) & ": " & Integer'Image(Value));
    end loop;
    
    -- Clear the list
    Clear(My_List);
    Put_Line("After clearing, is list empty? " & Boolean'Image(Is_Empty(My_List)));
end Example;