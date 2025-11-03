-- Generic package body for lists in Ada
with Ada.Unchecked_Deallocation;

package body Generic_List is

    function Create return List is
        L : List;
    begin
        return L;
    end Create;

    procedure Add(Item : in Item_Type; L : in out List) is
        New_Node : Node_Ptr := new Node'(Data => Item, Next => L.Head);
    begin
        L.Head := New_Node;
        L.Size := L.Size + 1;
    end Add;

    function Get(L : in List; Position : in Positive) return Item_Type is
        Current : Node_Ptr := L.Head;
        Counter : Positive := 1;
    begin
        if Position > L.Size then
            raise Constraint_Error with "Position out of bounds";
        end if;
        
        while Counter < Position loop
            Current := Current.Next;
            Counter := Counter + 1;
        end loop;
        
        return Current.Data;
    end Get;

    procedure Remove(L : in out List; Position : in Positive) is
        Current : Node_Ptr := L.Head;
        Previous : Node_Ptr := null;
        Counter : Positive := 1;
        
        procedure Free is new Ada.Unchecked_Deallocation(Node, Node_Ptr);
        Temp : Node_Ptr;
    begin
        if Position > L.Size then
            raise Constraint_Error with "Position out of bounds";
        end if;
        
        if Position = 1 then
            Temp := L.Head;
            L.Head := L.Head.Next;
            Free(Temp);
        else
            Previous := L.Head;
            for I in 1..Position-2 loop
                Previous := Previous.Next;
            end loop;
            
            Temp := Previous.Next;
            Previous.Next := Temp.Next;
            Free(Temp);
        end if;
        
        L.Size := L.Size - 1;
    end Remove;

    function Length(L : in List) return Natural is
    begin
        return L.Size;
    end Length;

    function Is_Empty(L : in List) return Boolean is
    begin
        return L.Size = 0;
    end Is_Empty;

    procedure Clear(L : in out List) is
        Current : Node_Ptr := L.Head;
        Next : Node_Ptr;
        
        procedure Free is new Ada.Unchecked_Deallocation(Node, Node_Ptr);
    begin
        while Current /= null loop
            Next := Current.Next;
            Free(Current);
            Current := Next;
        end loop;
        
        L.Head := null;
        L.Size := 0;
    end Clear;

end Generic_List;