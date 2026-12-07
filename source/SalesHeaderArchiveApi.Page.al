// Read-only API over Sales Header Archive (5107). Same fields and JSON names as the shared archive page (Pag50333 in the
// shared extension), plus the ship-to, requested delivery date, prices including VAT and payment terms that page lacks.
// A cancelled (deleted) order has no shipment, so its branch, requested date and price basis can only come from here.
// Replaces Pag50333 as the source of the salesHeaderArchives stream: id is the archive record's SystemId on both pages,
// so ids do not change. Lines are not a subpart (they have their own stream).
// Join to the order on no (+ docNoOccurrence, versionNo for one archive version); to Ship-to Address on
// sellToCustomerNo + shipToCode.

using Microsoft.Sales.Archive;

page 51037 "RGMC Sales Hdr Archive API"
{
    PageType = API;
    APIPublisher = 'aaronalvarez';
    APIGroup = 'customConnector';
    APIVersion = 'v1.0';
    EntityName = 'salesHeaderArchive';
    EntitySetName = 'salesHeaderArchives';
    Caption = 'RGMC Sales Hdr Archive API';

    SourceTable = "Sales Header Archive";
    ODataKeyFields = SystemId;

    DelayedInsert = true;
    InsertAllowed = false;
    ModifyAllowed = false;
    DeleteAllowed = false;

    layout
    {
        area(Content)
        {
            // --- Identity (same as Pag50333) ---
            field(id; Rec.SystemId)
            {
                Caption = 'id';
                Editable = false;
            }
            field(documentType; Rec."Document Type")
            {
                Caption = 'documentType';
                Editable = false;
            }
            field(no; Rec."No.")
            {
                Caption = 'no';
                Editable = false;
            }
            field(docNoOccurrence; Rec."Doc. No. Occurrence")
            {
                Caption = 'docNoOccurrence';
                Editable = false;
            }
            field(versionNo; Rec."Version No.")
            {
                Caption = 'versionNo';
                Editable = false;
            }

            // --- Customer (same as Pag50333) ---
            field(sellToCustomerNo; Rec."Sell-to Customer No.")
            {
                Caption = 'sellToCustomerNo';
                Editable = false;
            }
            field(sellToCustomerName; Rec."Sell-to Customer Name")
            {
                Caption = 'sellToCustomerName';
                Editable = false;
            }
            field(sellToContactNo; Rec."Sell-to Contact No.")
            {
                Caption = 'sellToContactNo';
                Editable = false;
            }

            // --- Dates (same as Pag50333) ---
            field(postingDate; Rec."Posting Date")
            {
                Caption = 'postingDate';
                Editable = false;
            }
            field(documentDate; Rec."Document Date")
            {
                Caption = 'documentDate';
                Editable = false;
            }
            field(orderDate; Rec."Order Date")
            {
                Caption = 'orderDate';
                Editable = false;
            }

            // --- Status / rep / location (same as Pag50333) ---
            field(status; Rec.Status)
            {
                Caption = 'status';
                Editable = false;
            }
            field(salespersonCode; Rec."Salesperson Code")
            {
                Caption = 'salespersonCode';
                Editable = false;
            }
            field(currencyCode; Rec."Currency Code")
            {
                Caption = 'currencyCode';
                Editable = false;
            }
            field(externalDocumentNo; Rec."External Document No.")
            {
                Caption = 'externalDocumentNo';
                Editable = false;
            }
            field(locationCode; Rec."Location Code")
            {
                Caption = 'locationCode';
                Editable = false;
            }
            field(shortcutDimension1Code; Rec."Shortcut Dimension 1 Code")
            {
                Caption = 'shortcutDimension1Code';
                Editable = false;
            }
            field(shortcutDimension2Code; Rec."Shortcut Dimension 2 Code")
            {
                Caption = 'shortcutDimension2Code';
                Editable = false;
            }

            // --- Archive audit (same as Pag50333) ---
            field(archivedBy; Rec."Archived By")
            {
                Caption = 'archivedBy';
                Editable = false;
            }
            field(dateArchived; Rec."Date Archived")
            {
                Caption = 'dateArchived';
                Editable = false;
            }
            field(timeArchived; Rec."Time Archived")
            {
                Caption = 'timeArchived';
                Editable = false;
            }

            // --- New on this page: ship-to, requested date, price basis, terms ---
            field(shipToCode; Rec."Ship-to Code")
            {
                Caption = 'shipToCode';
                Editable = false;
            }
            field(shipToName; Rec."Ship-to Name")
            {
                Caption = 'shipToName';
                Editable = false;
            }
            field(requestedDeliveryDate; Rec."Requested Delivery Date")
            {
                Caption = 'requestedDeliveryDate';
                Editable = false;
            }
            field(pricesIncludingVat; Rec."Prices Including VAT")
            {
                Caption = 'pricesIncludingVat';
                Editable = false;
            }
            field(paymentTermsCode; Rec."Payment Terms Code")
            {
                Caption = 'paymentTermsCode';
                Editable = false;
            }

            // --- Audit ---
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
