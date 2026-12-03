page 50194 OpportunityEntryEC
{
    PageType = ListPart;
    SourceTable = "Opportunity Entry";

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                field("Sales Cycle Stage"; "Sales Cycle Stage")
                {

                }
                field("Sales Cycle Stage Description"; "Sales Cycle Stage Description")
                {
                    Editable = false;
                }
                field(Start_Date; Start_Date)
                {

                }
                field("Date Closed"; "Date Closed")
                {

                }
                field("Salesperson Code"; "Salesperson Code")
                {

                }
            }
        }
    }


}