pageextension 50041 "SentEmailsExt" extends "Sent Emails"
{
    layout
    {

    }
    actions
    {

    }

    trigger OnOpenPage()
    var
        StartDate: DateTime;
    begin
        //CustomEmail.Copy(rec);
        // CustomEmail.TransferFields(rec);
        // page.Runmodal(50001, CustomEmail);
        SetNewerThan(StartDate);
        NewerThanDate := StartDate;
        SetDefaultDateFilterAndRefresh();

        GetSentEmails(EmailAccountId, NewerThanDate, SourceTableID, SourceSystemID, Rec);
        CurrPage.Update(false);
    end;




    local procedure SetDefaultDateFilterAndRefresh()
    var
        StartDate: DateTime;
    begin
        StartDate := CreateDateTime(DMY2Date(4, 1, 2024), 000000T);
        SetNewerThan(StartDate);
        NewerThanDate := StartDate;
        GetSentEmails(EmailAccountId, NewerThanDate, SourceTableID, SourceSystemID, Rec);
        CurrPage.Update(true);
    end;

    var
        IsPageInitialized: Boolean;
        // EmailImpl: Codeunit "Email Impl 2";
        NewerThanDate: DateTime;
        EmailAccountId, SourceSystemID : Guid;
        SourceTableID: Integer;
        HasSourceRecord: Boolean;
        NoSentEmails: Boolean;
        CustomEmail: record "Custom Email Archive";
        EmailViewPolicy: Interface "Email View Policy 2";
    // NewEmailMessageImpl, OldEmailMessageImpl : Codeunit "Email Message Impl.";
    // NewEmailMessage: Codeunit "Email Message";
    procedure GetSentEmails(AccountId: Guid; NewerThan: DateTime; SourceTableID: Integer; SourceSystemID: Guid; var SentEmails: Record "Sent Email" temporary)
    var
        EmailViewPolicy: Interface "Email View Policy 2";
    begin
        NewerThan := CreateDateTime(DMY2Date(4, 1, 2024), 000000T);
        if not SentEmails.IsEmpty() then
            SentEmails.DeleteAll();

        // if not IsNullGuid(AccountId) then
        //     SentEmails.SetRange("Account Id", AccountId);

        if NewerThan <> 0DT then
            SentEmails.SetRange(SentEmails.SystemCreatedAt, NewerThan, System.CurrentDateTime());

        // EmailViewPolicy := GetUserEmailViewPolicy();

        if SourceTableID <> 0 then
            if IsNullGuid(SourceSystemID) then
                EmailViewPolicy.GetSentEmails(SourceTableID, SentEmails)
            else
                EmailViewPolicy.GetSentEmails(SourceTableID, SourceSystemID, SentEmails)
      ;//  else
       //   EmailViewPolicy.GetSentEmails(SentEmails);
    end;

    // internal procedure GetUserEmailViewPolicy() Result: Enum "Email View Policy"
    // var
    //     EmailViewPolicy: Record "Email View Policy";
    //     Telemetry: Codeunit Telemetry;
    //     NullGuid: Guid;
    // begin
    //     //Try get the user's view policy
    //     if EmailViewPolicy.Get(UserSecurityId()) then begin
    //         EmitUsedTelemetry(EmailViewPolicy);
    //         exit(EmailViewPolicy."Email View Policy");
    //     end;

    //     // Try get the default view policy
    //     if EmailViewPolicy.Get(NullGuid) then
    //         exit(EmailViewPolicy."Email View Policy");

    //     // Fallback to "All Related Records Emails" if email view policy has not been configured
    //     Result := Enum::"Email View Policy"::AllRelatedRecordsEmails;

    //     Telemetry.LogMessage('0000GPE', StrSubstNo(EmailViewPolicyDefaultTxt, Result.AsInteger()), Verbosity::Normal, DataClassification::SystemMetadata);
    //     exit(Result);
    // end;

}
interface "Email View Policy 2"
{
    /// <summary>
    /// Get sent emails that policy allow.
    /// </summary>
    /// <param name="SentEmails">The record to contain the sent emails.</param>
    procedure GetSentEmails(var SentEmails: Record "Sent Email" temporary);

    /// <summary>
    /// Get outbox email that policy allow.
    /// </summary>
    /// <param name="OutboxEmails">The record to contain the outbox emails.</param>
    procedure GetOutboxEmails(var OutboxEmails: Record "Email Outbox" temporary);

    /// <summary>
    /// Get sent emails that policy allow for a given entity.
    /// </summary>
    /// <param name="SourceTableId">Table id for the entity.</param>
    /// <param name="SentEmails">The record to contain the sent emails.</param>
    procedure GetSentEmails(SourceTableId: Integer; var SentEmails: Record "Sent Email" temporary);

    /// <summary>
    /// Get outbox emails that policy allow for a given entity.
    /// </summary>
    /// <param name="SourceTableId">Table id for the entity.</param>
    /// <param name="OutboxEmails">The record to contain the outbox emails.</param>
    procedure GetOutboxEmails(SourceTableId: Integer; var OutboxEmails: Record "Email Outbox" temporary);

    /// <summary>
    /// Get sent emails that policy allow for a given record.
    /// </summary>
    /// <param name="SourceTableId">Table id for the entity.</param>
    /// <param name="SourceSystemId">System id for the record.</param>
    /// <param name="SentEmails">The record to contain the sent emails.</param>
    procedure GetSentEmails(SourceTableId: Integer; SourceSystemId: Guid; var SentEmails: Record "Sent Email" temporary);

    /// <summary>
    /// Get outbox emails that policy allow for a given record.
    /// </summary>
    /// <param name="SourceTableId">Table id for the entity.</param>
    /// <param name="SourceSystemId">System id for the record.</param>
    /// <param name="OutboxEmails">The record to contain the outbox emails.</param>
    procedure GetOutboxEmails(SourceTableId: Integer; SourceSystemId: Guid; var OutboxEmails: Record "Email Outbox" temporary);

    /// <summary>
    /// Establish if User has access to sent email.
    /// </summary>
    /// <param name="SentEmail">Record in Sent Email</param>
    /// <returns>Returns true if User has access to view sent email.
    /// Otherwise false.</returns>
    procedure HasAccess(SentEmail: Record "Sent Email"): Boolean;

    /// <summary>
    /// Establish if User has access to email in outbox.
    /// </summary>
    /// <param name="OutboxEmail">Record in Email Outbox</param>
    /// <returns>Returns true if User has access to view sent email.
    /// Otherwise false.</returns>
    procedure HasAccess(OutboxEmail: Record "Email Outbox"): Boolean;
}

