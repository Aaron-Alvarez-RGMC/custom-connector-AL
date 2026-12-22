// Read-only API over table 51038 "RGMC Deleted Sales Doc Log": one row per deleted Sales Header / Sales Line, any
// document type. Staging drops from the order streams every header whose id = recordSystemId, every line whose id =
// recordSystemId, and every line of a deleted header (documentType + documentNo), when deletedAt is not before the
// row's lastModifiedDateTime (a document deleted and re-created under the same number is kept).
// sourceTableNo: 36 = Sales Header, 37 = Sales Line. lineNo is 0 for a header. Incremental on lastModifiedDateTime.

page 51040 "RGMC Deleted Sales Doc API"
{
    PageType = API;
    APIPublisher = 'aaronalvarez';
    APIGroup = 'customConnector';
    APIVersion = 'v1.0';
    EntityName = 'deletedSalesDocument';
    EntitySetName = 'deletedSalesDocuments';
    Caption = 'RGMC Deleted Sales Doc API';

    SourceTable = "RGMC Deleted Sales Doc Log";
    ODataKeyFields = SystemId;
    Editable = false;

    DelayedInsert = true;
    InsertAllowed = false;
    ModifyAllowed = false;
    DeleteAllowed = false;

    layout
    {
        area(Content)
        {
            field(id; Rec.SystemId)
            {
                Caption = 'id';
                Editable = false;
            }
            field(entryNo; Rec."Entry No.")
            {
                Caption = 'entryNo';
                Editable = false;
            }
            field(sourceTableNo; Rec."Source Table No.")
            {
                Caption = 'sourceTableNo';
                Editable = false;
            }
            field(documentType; Rec."Document Type")
            {
                Caption = 'documentType';
                Editable = false;
            }
            field(documentNo; Rec."Document No.")
            {
                Caption = 'documentNo';
                Editable = false;
            }
            field(lineNo; Rec."Line No.")
            {
                Caption = 'lineNo';
                Editable = false;
            }
            field(recordSystemId; Rec."Record SystemId")
            {
                Caption = 'recordSystemId';
                Editable = false;
            }
            field(deletedAt; Rec."Deleted At")
            {
                Caption = 'deletedAt';
                Editable = false;
            }
            field(companyName; CurrentCompanyName)
            {
                Caption = 'companyName';
                Editable = false;
            }
            field(lastModifiedDateTime; Rec.SystemModifiedAt)
            {
                Caption = 'lastModifiedDateTime';
                Editable = false;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        CurrentCompanyName := CompanyName();
    end;

    var
        CurrentCompanyName: Text[30];
}
