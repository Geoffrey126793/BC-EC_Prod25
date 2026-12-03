pageextension 70124 pageextension70124 extends "Contact List"
{
    layout
    {
        addafter("Language Code")
        {
            field(Responsabilites; Responsabilites)
            {
            }
            field("First Name"; "First Name")
            {
            }
            field(Address; Address)
            {
            }
            field(City; City)
            {
            }
        }
    }
    actions
    {
        addafter(NewSalesQuote)
        {
            action("Créer contact lié")
            {
                Caption = 'Créer contact lié';
                Promoted = true;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    Cont: Record Contact;
                begin
                    Cont.Reset;
                    Cont.Init;
                    Cont."No." := '';
                    Cont.Validate(Type, Cont.Type::Person);
                    Cont.Validate("Company No.", GetFilter("Company No."));
                    Cont.Insert(true);
                    PAGE.Run(5050, Cont);
                end;
            }
        }
    }
    var
        AB6Tools: Codeunit "Absys - tools PJ";
        UserMgt: Codeunit "User Setup Management";

    trigger OnOpenPage()
    begin
        if not (AB6Tools.GetRole('SALES-CUST2') or (AB6Tools.GetRole('COMMERCIAUX'))) then
            Error('Désactivé');
        if UserMgt.GetRespCenter(0, '') <> '' then begin
            FilterGroup(9);
            SetFilter("Salesperson Code", UserMgt.GetRespCenter(0, ''));
            FilterGroup(0);
        end;
    end;


}

