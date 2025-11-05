namespace ForSATAWARE_TECHNOLOGIES.ForSATAWARE_TECHNOLOGIES;

using Microsoft.Foundation.Comment;
using Microsoft.Foundation.Attachment;

pageextension 50006 CommentSheet extends "Comment Sheet"
{
    layout
    {
        addlast(FactBoxes)
        {
            systempart(links; links)
            {
                ApplicationArea = All;
                //SubPageLink = ;//"Record ID" = field(RecId);
            }
            part("Doc. Attachment List Factbox"; "Doc. Attachment List Factbox")
            {
                ApplicationArea = All;
                SubPageLink = "Table ID" = const(18), "No." = field("No.");//5900
                Visible = Rec."No." <> '';
            }
        }
    }
    actions
    {

    }

}
