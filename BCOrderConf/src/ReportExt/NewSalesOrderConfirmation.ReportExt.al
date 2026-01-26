reportextension 50100 "New Sales Order Confirmation" extends "Standard Sales - Order Conf."
{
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

        }
        add(Line)
        {
           
            column(LineDiscountAmount; "Line Discount Amount")
            {
            }
        }
    }
}
