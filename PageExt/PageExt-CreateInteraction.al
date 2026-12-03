pageextension 50126 CreateInteractionEC extends "Create Interaction"
{
    layout
    {
        modify("Correspondence Type")
        {
            visible = false;
        }
        modify("Information Flow")
        {
            visible = false;
        }
        modify("Initiated By")
        {
            visible = false;
        }
        modify(Evaluation)
        {
            visible = false;
        }
        modify("Interaction Successful")
        {
            visible = false;
        }
        modify("Cost (LCY)")
        {
            visible = false;
        }
        modify("Duration (Min.)")
        {
            visible = false;
        }
        modify("Campaign Description")
        {
            visible = false;
        }
        modify("Campaign Target")
        {
            visible = false;
        }
        modify("Campaign Response")
        {
            visible = false;
        }
        modify("Opportunity Description")
        {
            visible = false;
        }
        addafter(General)
        {
            group(Resume)
            {
                Caption = 'Résumé';

                field("Résumé"; Rec."Résumé")
                {
                    ApplicationArea = All;
                    MultiLine = true;
                    ShowCaption = false;
                }
            }
        }

    }


}