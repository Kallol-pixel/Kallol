pageextension 50004 ServiceOrder extends "Service Order"
{
    layout
    {
        addbefore("Customer No.")
        {
            field("Check Status"; Rec."Check Status")
            {
                ApplicationArea = all;
                Editable = false;
            }
        }
    }
    trigger OnOpenPage()
    var
        RecUser: Record User;

    begin
        if rec."Check Status" = true then begin
            RecUser.Reset();
            RecUser.SetRange("User Security ID", rec.SystemModifiedBy);
            if RecUser.FindFirst() then begin
                Message('%1 is currently working on this Service Order. Click OK to switch to View Only Mode.', RecUser."User Name");
                // VarMessage := format(Message('%1 is currently working on this Service Order. Click OK to switch to View Only Mode.', RecUser."User Name"));
                CurrPage.Editable(false);
            end;
        end;
        rec."Check Status" := true;
        Rec.Modify(true);
    end;

    trigger OnModifyRecord(): Boolean
    begin
        rec."Live Status" := rec."Live Status"::"In Progress";
        CurrPage.Update(false);
    end;

    // trigger OnAfterGetRecord()
    // var
    // begin
    //     Serheader.reset;
    //     Serheader.SetRange("Document Type", Rec."Document Type");
    //     Serheader.SetRange("No.", rec."No.");
    //     if Serheader.FindFirst() then begin
    //         if rec."Check Status" = true then begin
    //             Serheader."Live Status" := Serheader."Live Status"::"In Progress";
    //             Serheader.Modify(true);
    //         end else begin
    //             Serheader."Live Status" := Serheader."Live Status"::Open;
    //             Serheader.Modify(true);
    //         end;

    //     end;
    // end;

    trigger OnClosePage()
    var
        RecUser: Record User;
    begin
        RecUser.Reset();
        RecUser.SetRange("User Security ID", rec.SystemModifiedBy);
        if RecUser.FindFirst() then begin
            Serheader.reset;
            Serheader.SetRange("Document Type", Rec."Document Type");
            Serheader.SetRange("No.", rec."No.");
            if Serheader.FindFirst() then begin
                Serheader."Live Status" := rec."Live Status"::Open;
                Serheader."Check Status" := false;
                Serheader.Modify(false);
            end;
        end
        else begin
            RecUser.Reset();
            RecUser.SetRange("User Security ID", rec.SystemModifiedBy);
            if not RecUser.FindFirst() then begin
                // Serheader.reset;
                // Serheader.SetRange("Document Type", Rec."Document Type");
                // Serheader.SetRange("No.", rec."No.");
                // if Serheader.FindFirst() then begin
                rec."Live Status" := rec."Live Status"::"In Progress";
                rec."Check Status" := false;
                rec.Modify(false);
            end;
        end;
    end;
    // end;

    var
        Serheader: Record "Service Header";
        VarMessage: text;
}

