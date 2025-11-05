
table 50150 "Custom Email Archive"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            DataClassification = SystemMetadata;
            AutoIncrement = true;
        }
        field(2; "Sent Date"; DateTime)
        {
            DataClassification = SystemMetadata;
        }
        field(3; "Subject"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(4; "To Address"; Text[250])
        {
            DataClassification = EndUserIdentifiableInformation;
        }
        field(5; "From Address"; Text[250])
        {
            DataClassification = EndUserIdentifiableInformation;
        }
        field(6; "Body Part 1"; Text[2048])
        {
            DataClassification = CustomerContent;
        }
        field(7; "Body Part 2"; Text[2048])
        {
            DataClassification = CustomerContent;
        }
        field(8; "Body Part 3"; Text[2048])
        {
            DataClassification = CustomerContent;
        }
        field(9; "Body Part 4"; Text[2048])
        {
            DataClassification = CustomerContent;
        }
        field(10; "Related Record ID"; RecordId)
        {
            DataClassification = SystemMetadata;
        }
        field(11; "Email Type"; Option)
        {
            OptionMembers = " ","Sales","Purchase","Service","General";
            DataClassification = SystemMetadata;
        }
        field(12; "User ID"; Code[50])
        {
            DataClassification = EndUserIdentifiableInformation;
        }
        field(13; "Is Successful"; Boolean)
        {
            DataClassification = SystemMetadata;
        }
        field(14; "Error Message"; Text[500])
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(SentDate; "Sent Date") { }
        key(UserDate; "User ID", "Sent Date") { }
    }
}







