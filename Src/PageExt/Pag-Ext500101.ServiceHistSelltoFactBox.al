pageextension 50110 "ServiceHistSellToFactBoxExt" extends "Service Hist. Sell-to FactBox"
{
    layout
    {
        addafter("No.")
        {
            field(Comment; rec.Comment)
            {
                ApplicationArea = all;
                trigger OnDrillDown()
                var
                    CommentSheetPage: Page "Comment Sheet";
                    CommentLineRec: Record "Comment Line";
                begin
                    if Rec."No." = '' then
                        Error('No Sell-to Customer found.');
                    CommentLineRec.SetRange("Table Name", CommentLineRec."Table Name"::Customer);
                    CommentLineRec.SetRange("No.", Rec."No.");
                    // Message(format(CommentLineRec.count));
                    CommentSheetPage.SetTableView(CommentLineRec);
                    CommentSheetPage.RunModal();
                end;
            }
        }
    }
    // trigger OnAfterGetCurrRecord()
    // var
    //     CommentSheetPage: Page "Comment Sheet";
    //     CommentLineRec: Record "Comment Line";
    // begin
    //     CommentLineRec.SetRange("Table Name", CommentLineRec."Table Name"::Customer);
    //     CommentLineRec.SetRange("No.", Rec."No.");
    //     // Message(format(CommentLineRec.count));
    //     if CommentLineRec.Comment <> '' then begin
    //         Rec.Comment := true;
    //         rec.modify(true);
    //         CurrPage.Update(true);
    //     end;
    // end;

    // trigger OnOpenPage()
    // var
    //     CommentSheetPage: Page "Comment Sheet";
    //     CommentLineRec: Record "Comment Line";
    // begin
    //     CommentLineRec.SetRange("Table Name", CommentLineRec."Table Name"::Customer);
    //     CommentLineRec.SetRange("No.", Rec."No.");
    //     // Message(format(CommentLineRec.count));
    //     if CommentLineRec.Comment <> '' then begin
    //         Rec.Comment := true;
    //         rec.modify(true);
    //         //  CurrPage.Update(true);
    //     end;
    // end;
    trigger OnAfterGetCurrRecord()
    var
        CommentLineRec: Record "Comment Line";
    begin
        // Filter related comment lines for the current Customer
        CommentLineRec.Reset();
        CommentLineRec.SetRange("Table Name", CommentLineRec."Table Name"::Customer);
        CommentLineRec.SetRange("No.", Rec."No.");

        // If there exists at least one non-empty Comment Line
        if CommentLineRec.FindFirst() then begin
            if CommentLineRec.Comment <> '' then begin
                if not Rec.Comment then begin
                    Rec.Comment := true;
                    Rec.Modify(true);
                    CurrPage.Update(false);
                end;
            end;
        end else begin
            // If no comments exist, clear the flag
            if Rec.Comment then begin
                Rec.Comment := false;
                Rec.Modify(true);
                CurrPage.Update(false);
            end;
        end;
    end;


    var
        comment: text;
}
