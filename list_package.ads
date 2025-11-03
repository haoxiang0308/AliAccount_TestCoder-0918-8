generic
    type Item_Type is private;
package List_Package is
    type List is private;
    
    -- Constructor
    function Create return List;
    
    -- Add an item to the list
    procedure Append(L : in out List; Item : in Item_Type);
    
    -- Get item at index (1-based)
    function Get(L : in List; Index : in Integer) return Item_Type;
    
    -- Set item at index (1-based)
    procedure Set(L : in out List; Index : in Integer; Item : in Item_Type);
    
    -- Get the length of the list
    function Length(L : in List) return Integer;
    
    -- Check if the list is empty
    function Is_Empty(L : in List) return Boolean;
    
    -- Remove item at index
    procedure Remove(L : in out List; Index : in Integer);
    
    -- Clear all items from the list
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
        Size : Integer := 0;
    end record;
end List_Package;