reportextension 50100 "New Sales Order Confirmation" extends "Standard Sales - Order Conf."
{
    WordLayout = './src/ReportExt/Layouts/NewSalesOrderConf.docx';
    dataset
    {
        add(Header)
        {
            column(PostingDate; "Posting Date")
            {
            }

            column(No; "No.")
            {
            }
            column(SelltoCustomerName; "Sell-to Customer Name")
            {
            }
            column(SelltoAddress; "Sell-to Address")
            {
            }
            column(SelltoEMail; "Sell-to E-Mail")
            {
            }
            column(PostingDateLbl; PostingDateLbl)
            {

            }
            column(DocumentDateLbl; DocumentDateLbl)
            {

            }
            column(ABNLbl; ABNLbl)
            {

            }
            column(CompanyEmailLbl; CompanyEmailLbl)
            {

            }
            column(CompanyPhoneLbl; CompanyPhoneLbl)
            {

            }
            column(CustomerPhoneLbl; CustomerPhoneLbl)
            {

            }
            column(CustomerEmailLbl; CustomerEmailLbl)
            {

            }
            
        }
        add(Line)
        {

            column(LineDiscountAmount; "Line Discount Amount")
            {
            }
            column(LineDiscountLbl; LineDiscountLbl)
            {

            }

        }
    }
    var
        PostingDateLbl: Label 'Posting Date';
        DocumentDateLbl: Label 'Document No';
        ABNLbl: Label 'ABN';
        CompanyEmailLbl: Label 'Company Email';
        CompanyPhoneLbl: Label 'Company Phone';
        CustomerPhoneLbl: Label 'Customer Phone';
        CustomerEmailLbl: Label 'Customer Email';
        LineDiscountLbl: Label 'Line Discount Amt';
 

}
