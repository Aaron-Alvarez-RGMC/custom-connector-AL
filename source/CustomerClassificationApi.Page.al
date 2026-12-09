// Read-only API over Customer (18) exposing the classification and commercial fields no existing customer API page
// publishes: Dept Code / Sub Dept Code / Class Code (RGMC Base Extension, fields 50100-50102, integers), Territory,
// price and discount groups, payment terms and the customer's default salesperson. The legacy SBIC system keeps a
// customer class and group; these are the candidate BC equivalents if the business fills them. Natural key: number.
// 1.0.4.4 makes this the Customer Card page: it adds the stored Customer Card fields of the General, Address & Contact,
// Invoicing, Payments and Shipping sections (Base Application), plus WHT Business Posting Group and Business Style
// (PHTAX extension, fields 80075 / 80076), and Date Open, Store Status and Prod Shelf Life (RGMC Business Central Ext,
// fields 50250-50252). The first 15 fields keep their names, so existing consumers are unaffected.
// Not here: card figures BC calculates on the page (Overdue Balance, Total Sales / Costs / Profit / Profit % for the
// fiscal year, Balance As Vendor), because FlowFields do not change SystemModifiedAt and an incremental sync would miss
// their changes; and WHT Product Posting Group, Print EWT (not in RGMC Business Central Ext 1.0.2.6, the symbols on
// hand) and Mall Sales Tender Type (PHMALL, no symbols on hand): deferred until those symbols are downloaded.

using Microsoft.Sales.Customer;

page 51017 "RGMC Cust Classification API"
{
    PageType = API;
    APIPublisher = 'aaronalvarez';
    APIGroup = 'customConnector';
    APIVersion = 'v1.0';
    EntityName = 'customerClassification';
    EntitySetName = 'customerClassifications';
    Caption = 'RGMC Customer Classification API';

    SourceTable = Customer;
    ODataKeyFields = SystemId;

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
            field(number; Rec."No.")
            {
                Caption = 'number';
                Editable = false;
            }
            field(name; Rec.Name)
            {
                Caption = 'name';
                Editable = false;
            }

            // --- RGMC Base Extension classification ---
            field(deptCode; Rec."Dept Code")
            {
                Caption = 'deptCode';
                Editable = false;
            }
            field(subDeptCode; Rec."Sub Dept Code")
            {
                Caption = 'subDeptCode';
                Editable = false;
            }
            field(classCode; Rec."Class Code")
            {
                Caption = 'classCode';
                Editable = false;
            }

            // --- Standard commercial fields ---
            field(salespersonCode; Rec."Salesperson Code")
            {
                Caption = 'salespersonCode';
                Editable = false;
            }
            field(territoryCode; Rec."Territory Code")
            {
                Caption = 'territoryCode';
                Editable = false;
            }
            field(customerPriceGroup; Rec."Customer Price Group")
            {
                Caption = 'customerPriceGroup';
                Editable = false;
            }
            field(customerDiscGroup; Rec."Customer Disc. Group")
            {
                Caption = 'customerDiscGroup';
                Editable = false;
            }
            field(paymentTermsCode; Rec."Payment Terms Code")
            {
                Caption = 'paymentTermsCode';
                Editable = false;
            }
            field(pricesIncludingVat; Rec."Prices Including VAT")
            {
                Caption = 'pricesIncludingVat';
                Editable = false;
            }
            field(blocked; Rec.Blocked)
            {
                Caption = 'blocked';
                Editable = false;
            }

            // --- General (Base Application) ---
            field(name2; Rec."Name 2")
            {
                Caption = 'name2';
                Editable = false;
            }
            field(searchName; Rec."Search Name")
            {
                Caption = 'searchName';
                Editable = false;
            }
            field(icPartnerCode; Rec."IC Partner Code")
            {
                Caption = 'icPartnerCode';
                Editable = false;
            }
            field(privacyBlocked; Rec."Privacy Blocked")
            {
                Caption = 'privacyBlocked';
                Editable = false;
            }
            field(responsibilityCenter; Rec."Responsibility Center")
            {
                Caption = 'responsibilityCenter';
                Editable = false;
            }
            field(documentSendingProfile; Rec."Document Sending Profile")
            {
                Caption = 'documentSendingProfile';
                Editable = false;
            }
            field(lastDateModified; Rec."Last Date Modified")
            {
                Caption = 'lastDateModified';
                Editable = false;
            }
            field(disableSearchByName; Rec."Disable Search by Name")
            {
                Caption = 'disableSearchByName';
                Editable = false;
            }

            // --- General (RGMC Business Central Ext) ---
            field(dateOpen; Rec."Date Open")
            {
                Caption = 'dateOpen';
                Editable = false;
            }
            field(storeStatus; Rec."Store Status")
            {
                Caption = 'storeStatus';
                Editable = false;
            }
            field(prodShelfLife; Rec."Prod Shelf Life")
            {
                Caption = 'prodShelfLife';
                Editable = false;
            }

            // --- Address & Contact (Base Application) ---
            field(mobilePhoneNo; Rec."Mobile Phone No.")
            {
                Caption = 'mobilePhoneNo';
                Editable = false;
            }
            field(faxNo; Rec."Fax No.")
            {
                Caption = 'faxNo';
                Editable = false;
            }
            field(languageCode; Rec."Language Code")
            {
                Caption = 'languageCode';
                Editable = false;
            }
            field(formatRegion; Rec."Format Region")
            {
                Caption = 'formatRegion';
                Editable = false;
            }
            field(primaryContactNo; Rec."Primary Contact No.")
            {
                Caption = 'primaryContactNo';
                Editable = false;
            }
            field(contactName; Rec.Contact)
            {
                Caption = 'contactName';
                Editable = false;
            }

            // --- Invoicing (Base Application) ---
            field(billToCustomerNo; Rec."Bill-to Customer No.")
            {
                Caption = 'billToCustomerNo';
                Editable = false;
            }
            field(eoriNumber; Rec."EORI Number")
            {
                Caption = 'eoriNumber';
                Editable = false;
            }
            field(gln; Rec.GLN)
            {
                Caption = 'gln';
                Editable = false;
            }
            field(useGlnInElectronicDocument; Rec."Use GLN in Electronic Document")
            {
                Caption = 'useGlnInElectronicDocument';
                Editable = false;
            }
            field(copySellToAddrToQteFrom; Rec."Copy Sell-to Addr. to Qte From")
            {
                Caption = 'copySellToAddrToQteFrom';
                Editable = false;
            }
            field(registrationNumber; Rec."Registration Number")
            {
                Caption = 'registrationNumber';
                Editable = false;
            }
            field(genBusPostingGroup; Rec."Gen. Bus. Posting Group")
            {
                Caption = 'genBusPostingGroup';
                Editable = false;
            }
            field(vatBusPostingGroup; Rec."VAT Bus. Posting Group")
            {
                Caption = 'vatBusPostingGroup';
                Editable = false;
            }
            field(customerPostingGroup; Rec."Customer Posting Group")
            {
                Caption = 'customerPostingGroup';
                Editable = false;
            }
            field(allowLineDisc; Rec."Allow Line Disc.")
            {
                Caption = 'allowLineDisc';
                Editable = false;
            }
            field(invoiceDiscCode; Rec."Invoice Disc. Code")
            {
                Caption = 'invoiceDiscCode';
                Editable = false;
            }
            field(prepaymentPercent; Rec."Prepayment %")
            {
                Caption = 'prepaymentPercent';
                Editable = false;
            }
            field(partnerType; Rec."Partner Type")
            {
                Caption = 'partnerType';
                Editable = false;
            }
            field(intrastatPartnerType; Rec."Intrastat Partner Type")
            {
                Caption = 'intrastatPartnerType';
                Editable = false;
            }

            // --- Invoicing (PHTAX extension) ---
            field(whtBusinessPostingGroup; Rec.RAL_WHTBusinessPostingGroup)
            {
                Caption = 'whtBusinessPostingGroup';
                Editable = false;
            }
            field(businessStyle; Rec.RAL_BusinessStyle)
            {
                Caption = 'businessStyle';
                Editable = false;
            }

            // --- Payments (Base Application) ---
            field(applicationMethod; Rec."Application Method")
            {
                Caption = 'applicationMethod';
                Editable = false;
            }
            field(paymentMethodCode; Rec."Payment Method Code")
            {
                Caption = 'paymentMethodCode';
                Editable = false;
            }
            field(reminderTermsCode; Rec."Reminder Terms Code")
            {
                Caption = 'reminderTermsCode';
                Editable = false;
            }
            field(finChargeTermsCode; Rec."Fin. Charge Terms Code")
            {
                Caption = 'finChargeTermsCode';
                Editable = false;
            }
            field(cashFlowPaymentTermsCode; Rec."Cash Flow Payment Terms Code")
            {
                Caption = 'cashFlowPaymentTermsCode';
                Editable = false;
            }
            field(printStatements; Rec."Print Statements")
            {
                Caption = 'printStatements';
                Editable = false;
            }
            field(lastStatementNo; Rec."Last Statement No.")
            {
                Caption = 'lastStatementNo';
                Editable = false;
            }
            field(blockPaymentTolerance; Rec."Block Payment Tolerance")
            {
                Caption = 'blockPaymentTolerance';
                Editable = false;
            }
            field(preferredBankAccountCode; Rec."Preferred Bank Account Code")
            {
                Caption = 'preferredBankAccountCode';
                Editable = false;
            }
            field(excludeFromPmtPractices; Rec."Exclude from Pmt. Practices")
            {
                Caption = 'excludeFromPmtPractices';
                Editable = false;
            }

            // --- Shipping (Base Application) ---
            field(shipToCode; Rec."Ship-to Code")
            {
                Caption = 'shipToCode';
                Editable = false;
            }
            field(locationCode; Rec."Location Code")
            {
                Caption = 'locationCode';
                Editable = false;
            }
            field(combineShipments; Rec."Combine Shipments")
            {
                Caption = 'combineShipments';
                Editable = false;
            }
            field(reserve; Rec.Reserve)
            {
                Caption = 'reserve';
                Editable = false;
            }
            field(shippingAdvice; Rec."Shipping Advice")
            {
                Caption = 'shippingAdvice';
                Editable = false;
            }
            field(shipmentMethodCode; Rec."Shipment Method Code")
            {
                Caption = 'shipmentMethodCode';
                Editable = false;
            }
            field(shippingAgentCode; Rec."Shipping Agent Code")
            {
                Caption = 'shippingAgentCode';
                Editable = false;
            }
            field(shippingAgentServiceCode; Rec."Shipping Agent Service Code")
            {
                Caption = 'shippingAgentServiceCode';
                Editable = false;
            }
            field(shippingTime; Rec."Shipping Time")
            {
                Caption = 'shippingTime';
                Editable = false;
            }
            field(baseCalendarCode; Rec."Base Calendar Code")
            {
                Caption = 'baseCalendarCode';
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
