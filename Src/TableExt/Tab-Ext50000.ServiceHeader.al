tableextension 50147 ServiceHeader extends "Service Header"
{
    fields
    {
        field(50047; "Check Status"; Boolean)
        {
            Caption = 'Check Status';
            DataClassification = ToBeClassified;

        }
        field(50048; "Live Status"; Option)
        {
            OptionMembers = "","In Progress","Open";
            DataClassification = ToBeClassified;
        }
    }
    trigger OnModify()
    begin
        // If this user is not the same as the one who last modified
        if UserSecurityId() <> "SystemModifiedBy" then begin
            "Live Status" := "Live Status"::"In Progress";
        end;
    end;
}