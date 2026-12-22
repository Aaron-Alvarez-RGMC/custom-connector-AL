// Log of deleted Sales Header (36) and Sales Line (37) records, one row per deleted record, written only by codeunit
// 51039 "RGMC Deleted Sales Doc Logger". BC removes an order from Sales Header / Sales Line when it is fully invoiced,
// cancelled or cleaned up, and an incremental sync never sees a removed row. Downstream staging reads this log to
// drop documents BC no longer has, so the order streams can sync incrementally instead of by full refresh.
// Record SystemId is the SystemId of the deleted record (the id the order streams loaded). Line No. is 0 for a header.
// When posting deletes an order it may delete its lines without a line row each, so a header row stands for all of
// its lines. Rows are never modified; SystemModifiedAt = time logged = the incremental cursor of the API page.
// Every user may insert here through the logger only (indirect insert), so posting needs no new permission set.

using Microsoft.Sales.Document;

table 51038 "RGMC Deleted Sales Doc Log"
{
    Caption = 'RGMC Deleted Sales Doc Log';
    DataClassification = SystemMetadata;
    InherentEntitlements = RIX;
    InherentPermissions = iX;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            AutoIncrement = true;
        }
        field(2; "Source Table No."; Integer)
        {
            Caption = 'Source Table No.';
        }
        field(3; "Document Type"; Enum "Sales Document Type")
        {
            Caption = 'Document Type';
        }
        field(4; "Document No."; Code[20])
        {
            Caption = 'Document No.';
        }
        field(5; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(6; "Record SystemId"; Guid)
        {
            Caption = 'Record SystemId';
        }
        field(7; "Deleted At"; DateTime)
        {
            Caption = 'Deleted At';
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(Document; "Document Type", "Document No.", "Line No.")
        {
        }
        key(Modified; SystemModifiedAt)
        {
        }
    }
}
