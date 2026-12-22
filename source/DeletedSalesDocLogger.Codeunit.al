// Writes one row to table 51038 "RGMC Deleted Sales Doc Log" whenever a Sales Header or Sales Line is deleted, for
// every document type (orders today; invoices, credit memos and return orders can use the same log later).
// Database events (OnAfterDeleteEvent) are used on purpose: they are raised by Delete and DeleteAll with or without
// RunTrigger, so they also catch posting, which deletes the order with SalesHeader.Delete() and its lines with
// SalesLine.DeleteAll() without running the Sales Line OnDelete trigger or its integration events.
// This code runs inside posting and every document delete, so it must never stop one: temporary records are skipped,
// there is no Error / TestField path, and a failed insert is ignored. The insert runs in the same transaction as the
// delete, so a delete that is rolled back leaves no log row. Insert permission comes from this codeunit's Permissions
// and the table's inherent indirect insert, so users need no extra permission set.

using Microsoft.Sales.Document;

codeunit 51039 "RGMC Deleted Sales Doc Logger"
{
    Access = Internal;
    InherentEntitlements = X;
    InherentPermissions = X;
    Permissions = tabledata "RGMC Deleted Sales Doc Log" = i;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", 'OnAfterDeleteEvent', '', false, false)]
    local procedure LogSalesHeaderDelete(var Rec: Record "Sales Header"; RunTrigger: Boolean)
    begin
        if Rec.IsTemporary() then
            exit;
        InsertLogEntry(Database::"Sales Header", Rec."Document Type", Rec."No.", 0, Rec.SystemId);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", 'OnAfterDeleteEvent', '', false, false)]
    local procedure LogSalesLineDelete(var Rec: Record "Sales Line"; RunTrigger: Boolean)
    begin
        if Rec.IsTemporary() then
            exit;
        InsertLogEntry(Database::"Sales Line", Rec."Document Type", Rec."Document No.", Rec."Line No.", Rec.SystemId);
    end;

    local procedure InsertLogEntry(SourceTableNo: Integer; DocumentType: Enum "Sales Document Type"; DocumentNo: Code[20]; LineNo: Integer; RecordSystemId: Guid)
    var
        DeletedSalesDocLog: Record "RGMC Deleted Sales Doc Log";
    begin
        DeletedSalesDocLog.Init();
        DeletedSalesDocLog."Entry No." := 0;
        DeletedSalesDocLog."Source Table No." := SourceTableNo;
        DeletedSalesDocLog."Document Type" := DocumentType;
        DeletedSalesDocLog."Document No." := DocumentNo;
        DeletedSalesDocLog."Line No." := LineNo;
        DeletedSalesDocLog."Record SystemId" := RecordSystemId;
        DeletedSalesDocLog."Deleted At" := CurrentDateTime();
        if DeletedSalesDocLog.Insert() then;
    end;
}
