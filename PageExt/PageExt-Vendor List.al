pageextension 70086 pageextension70086 extends "Vendor List"
{
    layout
    {
        addafter("Lead Time Calculation")
        {
            field("E-Mail"; "E-Mail")
            {
            }
            field("VAT Registration No."; "VAT Registration No.")
            {
            }
            field("Purchases (LCY)"; "Purchases (LCY)")
            {
            }
            field("Address 2"; "Address 2")
            {
            }
            field("Criteria 1"; "Criteria 1")
            {
            }
            field(City; City)
            {
            }
        }
        addafter("Payments (LCY)")
        {
            field("Net Change"; "Net Change")
            {
            }
            field("Net Change (LCY)"; "Net Change (LCY)")
            {
            }
        }
    }
    actions
    {
        modify("Sent Emails_Promoted")
        { visible = false; }
        modify(ApplyTemplate_Promoted)
        { visible = false; }
        addafter(ApplyTemplate_Promoted)
        {
            actionref(Ledger_Promoted; "Ledger E&ntries")
            { }
        }

    }
}

