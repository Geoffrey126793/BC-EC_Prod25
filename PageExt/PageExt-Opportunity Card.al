pageextension 50125 OpportunityCardEC extends "Opportunity Card"
{
    layout
    {

        modify("Campaign No.")
        {
            Visible = false;
        }
        modify(Status)
        {
            Visible = false;
        }
        modify("Segment No.")
        {
            Visible = false;
        }
        modify("Sales Document No.")
        {
            visible = false;
        }
        modify("Sales Document Type")
        {
            Visible = false;
        }
        modify("Salesperson Code")
        {
            Visible = false;
        }
        modify(Closed)
        {
            Visible = false;
        }
        addafter(Closed)
        {
            field(StatusEC; StatusEC)
            { }
        }
        addafter(General)
        {
            group(Description1)
            {
                Caption = 'Description';
                field(DescriptionEC; DescriptionEC)
                {
                    MultiLine = true;
                    ShowCaption = false;
                }
            }
        }

        modify(Control25)
        {
            visible = false;
        }

        addfirst(FactBoxes)
        {
            part(OpportunityAttachments; "Document Attachment Factbox")
            {
                ApplicationArea = All;
                Caption = 'Pièces jointes';

                SubPageLink =
                    "Table ID" = CONST(167),
                    "No." = FIELD("No.");
            }
        }
    }
    actions
    {
        modify(CloseOpportunity)
        { Visible = false; }
        modify(CreateSalesQuote)
        { Visible = false; }
        modify("Activate the First Stage")
        { Visible = false; }
        modify("Show Sales Quote")
        { Visible = false; }
        modify("Postponed &Interactions")
        { Visible = false; }
        modify("T&asks")
        { Visible = false; }
        modify(Update)
        { Visible = false; }
    }

}