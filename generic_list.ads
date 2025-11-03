-- Generic package for lists in Ada
generic
    type Item_Type is private;
package Generic_List is
    
    type List is limited private;
    
    -- Create an empty list
    function Create return List;
    
    -- Add an item to the list
    procedure Add(Item : in Item_Type; L : in out List);
    
    -- Get item at position (1-based indexing)
    function Get(L : in List; Position : in Positive) return Item_Type;
    
    -- Remove item at position
    procedure Remove(L : in out List; Position : in Positive);
    
    -- Get the length of the list
    function Length(L : in List) return Natural;
    
    -- Check if the list is empty
    function Is_Empty(L : in List) return Boolean;
    
    -- Clear the list
    procedure Clear(L : in out List);
    
private
    type Node;
    type Node_Ptr is access Node;
    
    type Node is record
        Data : Item_Type;
        Next : Node_Ptr := null;
    end record;
    
    type List is record
        Head : Node_Ptr := null;
        Size : Natural := 0;
    end record;

end Generic_List;