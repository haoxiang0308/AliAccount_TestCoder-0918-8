with Unchecked_Deallocation;

package body List_Package is
    
    procedure Free is new Unchecked_Deallocation(Node, Node_Ptr);
    
    function Create return List is
        L : List;
    begin
        L.Head := null;
        L.Size := 0;
        return L;
    end Create;
    
    procedure Append(L : in out List; Item : in Item_Type) is
        New_Node : Node_Ptr := new Node;
        Current : Node_Ptr;
    begin
        New_Node.Data := Item;
        New_Node.Next := null;
        
        if L.Head = null then
            L.Head := New_Node;
        else
            Current := L.Head;
            while Current.Next /= null loop
                Current := Current.Next;
            end loop;
            Current.Next := New_Node;
        end if;
        
        L.Size := L.Size + 1;
    end Append;
    
    function Get(L : in List; Index : in Integer) return Item_Type is
        Current : Node_Ptr;
        Counter : Integer := 1;
    begin
        if Index < 1 or Index > L.Size then
            raise Constraint_Error with "Index out of bounds";
        end if;
        
        Current := L.Head;
        while Counter < Index loop
            Current := Current.Next;
            Counter := Counter + 1;
        end loop;
        
        return Current.Data;
    end Get;
    
    procedure Set(L : in out List; Index : in Integer; Item : in Item_Type) is
        Current : Node_Ptr;
        Counter : Integer := 1;
    begin
        if Index < 1 or Index > L.Size then
            raise Constraint_Error with "Index out of bounds";
        end if;
        
        Current := L.Head;
        while Counter < Index loop
            Current := Current.Next;
            Counter := Counter + 1;
        end loop;
        
        Current.Data := Item;
    end Set;
    
    function Length(L : in List) return Integer is
    begin
        return L.Size;
    end Length;
    
    function Is_Empty(L : in List) return Boolean is
    begin
        return L.Size = 0;
    end Is_Empty;
    
    procedure Remove(L : in out List; Index : in Integer) is
        Current, Previous : Node_Ptr;
        Counter : Integer := 1;
    begin
        if Index < 1 or Index > L.Size then
            raise Constraint_Error with "Index out of bounds";
        end if;
        
        Current := L.Head;
        
        if Index = 1 then
            L.Head := Current.Next;
            Free(Current);
        else
            Previous := L.Head;
            while Counter < Index - 1 loop
                Previous := Previous.Next;
                Counter := Counter + 1;
            end loop;
            
            Current := Previous.Next;
            Previous.Next := Current.Next;
            Free(Current);
        end if;
        
        L.Size := L.Size - 1;
    end Remove;
    
    procedure Clear(L : in out List) is
        Current, Next_Node : Node_Ptr;
    begin
        Current := L.Head;
        while Current /= null loop
            Next_Node := Current.Next;
            Free(Current);
            Current := Next_Node;
        end loop;
        
        L.Head := null;
        L.Size := 0;
    end Clear;

end List_Package;