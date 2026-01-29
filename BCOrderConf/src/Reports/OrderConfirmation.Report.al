report 50100 OrderConfirmation
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    DefaultLayout = Word;
    Caption = 'OrderConfirmation';
    WordLayout = './src/Reports/Layouts/OrderConfirmation.docx';
    dataset
    {
        dataitem(SalesHeader; "Sales Header")
        {
            RequestFilterFields = "No.", "Sell-to Customer No.", "No. Printed";
            RequestFilterHeading = 'Order Confirmation';
            column(No; "No.")
            {
            }
            column(PostingDate; "Posting Date")
            {
            }
            column(CompanyName; CompInfo.Name)
            {

            }
            column(CompanyAddress; CompInfo.Address)
            {

            }
            column(CompLogo; CompInfo.Picture)
            {

            }
            column(CompPhone; CompInfo."Phone No.")
            {

            }
            column(CompEmail; CompInfo."E-Mail")
            {

            }
            column(ABN; CompInfo."Registration No.")
            {

            }
            column(CompCountry; CompInfo."Country/Region Code")
            {

            }
            column(CompCity; CompInfo.City)
            {

            }
            column(CompCounty; CompInfo.County)
            {

            }
            column(CompPostcode; CompInfo."Post Code")
            {

            }
            column(CustomerName; Customer.Name)
            {
            }
            column(CustomerAddress; Customer.Address)
            {

            }
            column(CustomerEmail; Customer."E-Mail")
            {

            }
            column(CustomerPhone; Customer."Phone No.")
            {

            }
            column(Country; Customer."Country/Region Code")
            {

            }
            column(City; Customer.City)
            {

            }
            column(County; Customer.County)
            {

            }
            column(PostCode; Customer."Post Code")
            {

            }
            column(DocumentNO; DocumentNO)
            {

            }
            column(PostingDateL; PostingDateL)
            {

            }
            column(CompanyNameL; CompanyNameL)
            {

            }
            column(CompanyAddressL; CompanyAddressL)
            {

            }
            column(CompanyEmail; CompanyEmail)
            {

            }
            column(CompanyPhone; CompanyPhone)
            {

            }
            column(CustName; CustName)
            {

            }
            column(CustAddress; CustAddress)
            {

            }
            column(CustEmail; CustEmail)
            {

            }
            column(CustPhone; CustPhone)
            {

            }
            column(Orderlbl; Orderlbl)
            {

            }



            dataitem("Sales Line"; "Sales Line")
            {
                DataItemLink = "Document No." = field("No.");
                DataItemLinkReference = SalesHeader;
                column(Type; Type)
                {
                }
                column(No_; "No.")
                {

                }
                column(Description; Description)
                {

                }
                column(Quantity; Quantity)
                {

                }
                column(Unit_of_Measure; "Unit of Measure")
                {

                }
                column(Unit_Price; "Unit Price")
                {

                }
                column(VAT__; "VAT %")
                {

                }
                column(Line_Discount_Amount; "Line Discount Amount")
                {

                }
                column(Net_Amounts; GetNetTotal("Document No."))
                {

                }
                column(Gross_Amount; GetGrossTotal("Document No."))
                {

                }
                column(Line_Amount; "Line Amount")
                {

                }
                column(TypeNoLbl; TypeNoLbl)
                {

                }
                column(DescLbl; DescLbl)
                {

                }
                column(QtyLbl; QtyLbl)
                {

                }
                column(Uomlbl; Uomlbl)
                {

                }
                column(UnitPricelbl; UnitPricelbl)
                {

                }
                column(VATlbl; VATlbl)
                {

                }
                column(LineDiscAmtLbl; LineDiscAmtLbl)
                {

                }
                column(LineAmtlbl; LineAmtlbl)
                {

                }
                column(GrossTotallbl; GrossTotallbl)
                {

                }
                column(NetTotallbl; NetTotallbl)
                {

                }






            }
            trigger OnAfterGetRecord()
            begin
                CompInfo.Get();
                CompInfo.CalcFields(Picture);

                if not Customer.Get("Sell-to Customer No.") then
                    Error(OrderNoErrMsg);
                TotalNet := 0;
                TotalGross := 0;


            end;


        }
    }
    requestpage
    {
        layout
        {
            area(Content)
            {
                group(GroupName)
                {
                }
            }
        }
        actions
        {
            area(Processing)
            {
            }
        }

        trigger OnFindRecord(Which: Text): Boolean

        begin
            Message(SalesHeader."Sell-to Customer No.");
            Customer.Get(SalesHeader."Sell-to Customer No.")
        end;
    }

    var
        CompInfo: Record "Company Information";
        Customer: Record Customer;
        DocumentNO: Label 'Document No';
        PostingDateL: Label 'Posting Date';
        CompanyNameL: Label 'Company Name';
        CompanyABN: Label 'ABN';
        CompanyPhone: Label 'Phone';
        CompanyEmail: Label 'Email';
        CompanyAddressL: Label 'Address';
        CustName: Label 'Customer Name';
        CustPhone: Label 'Phone';
        CustEmail: Label 'Email';
        CustAddress: Label 'Address';
        LineType: Label 'Type';
        TypeNoLbl: Label 'No.';
        Uomlbl: Label 'UOM';
        UnitPricelbl: Label 'Unit Price';
        VATlbl: Label 'GST';
        LineDiscAmtLbl: Label 'Line Disc Amt.';
        NetTotallbl: Label 'Net Total';
        GrossTotallbl: Label 'Gross Total';
        DescLbl: Label 'Description';
        QtyLbl: Label 'Quantity';
        LineAmtlbl: Label 'Line Amount';
        TotalNet: Decimal;
        TotalGross: Decimal;
        Orderlbl: Label 'Order Confirmation';
        OrderNoErrMsg: Label 'Select atleast one sales order';


    local procedure GetNetTotal(SaleOrderNo: Code[20]): Decimal
    var
        SalesLine: Record "Sales Line";
    begin
        SalesLine.Reset();
        SalesLine.SetRange("Document No.", SaleOrderNo);
        SalesLine.CalcSums("Line Amount");
        exit(SalesLine."Line Amount");
    end;

    local procedure GetGrossTotal(SaleOrderNo: Code[20]): Decimal
    var
        SalesLine: Record "Sales Line";
    begin
        SalesLine.Reset();
        SalesLine.SetRange("Document No.", SaleOrderNo);
        SalesLine.CalcSums("Line Amount");
        exit(SalesLine."Line Amount");
    end;




}
