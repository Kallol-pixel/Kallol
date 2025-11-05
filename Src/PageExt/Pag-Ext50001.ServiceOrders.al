pageextension 50000 ServiceOrders extends "Service Orders"
{
    layout
    {
        addbefore(Status)
        {
            field("Live Status"; Rec."Live Status")
            {
                ApplicationArea = all;
                Editable = false;
            }

        }
    }
    trigger OnOpenPage()
    var
        RecUser: record user;
    begin
        if rec."No." <> '' then begin
            RecUser.Reset();
            RecUser.SetRange("User Security ID", rec.SystemModifiedBy);
            if not RecUser.FindFirst() then begin
                rec."Live Status" := rec."Live Status"::"In Progress";
                rec.modify(true);
                CurrPage.update(false);
            end;
        end;
    end;

    // trigger OnAfterGetRecord()
    // begin
    //     if rec."Check Status" = false then begin
    //         Rec."Live Status" := rec."Live Status"::Open;
    //         CurrPage.Update(false);
    //     end;
    // end;

    // trigger OnAfterGetCurrRecord()
    // begin
    //     CurrPage.Update(false);
    // end;
}

