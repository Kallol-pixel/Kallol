codeunit 50001 eventSub
{
    [EventSubscriber(ObjectType::Table, Database::"Service Header", OnAfterModifyEvent, '', true, true)]
    local procedure OnAfterModifyEvent(var Rec: Record "Service Header"; var xRec: Record "Service Header"; RunTrigger: Boolean)
    var
        PageMgt: Codeunit "Page Management";
    begin
        if rec."Check Status" = false then
            RunTrigger := true;
    end;

}
