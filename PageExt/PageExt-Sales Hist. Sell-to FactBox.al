pageextension 50002 SalesHistFactBox extends "Sales Hist. Sell-to FactBox"
{
    layout
    {
        addafter("NoofPstdCreditMemosTile")
        {
            field(NbEchantillonsEnCours; NbEchantillonsEnCours)
            {
                Caption = 'Echantillons en cours';
                trigger OnDrillDown()
                var
                    SalesH: record "Sales Header";
                begin
                    SalesH.RESET;
                    SalesH.SETRANGE("Document Type", SalesH."Document Type"::Order);
                    SalesH.SETRANGE("Location Code", 'RD');
                    SalesH.SETRANGE("Bill-to Customer No.", Rec."No.");
                    Page.Run(Page::"Sales Order List", SalesH);
                end;
            }
            field(NbEchantillonsEnvoyes; NbEchantillonsEnvoyes)
            {
                Caption = 'Echantillons envoyés';
                trigger OnDrillDown()
                var
                    SalesExp: record "Sales Shipment Header";
                begin
                    SalesExp.RESET;
                    SalesExp.SETRANGE("Location Code", 'RD');
                    SalesExp.SETRANGE("Bill-to Customer No.", Rec."No.");
                    Page.Run(Page::"Posted Sales Shipments", SalesExp);
                end;
            }

        }
    }
    var
        NbEchantillonsEnCours: Integer;
        NbEchantillonsEnvoyes: Integer;

    trigger OnAfterGetRecord()
    var
        SalesH: record "Sales Header";
        SalesExp: record "Sales Shipment Header";
    begin
        SalesH.RESET;
        SalesH.SETRANGE("Document Type", SalesH."Document Type"::Order);
        SalesH.SETRANGE("Location Code", 'RD');
        SalesH.SETRANGE("Bill-to Customer No.", Rec."No.");
        NbEchantillonsEnCours := SalesH.Count;
        SalesExp.RESET;
        SalesExp.SETRANGE("Location Code", 'RD');
        SalesExp.SETRANGE("Bill-to Customer No.", Rec."No.");
        NbEchantillonsEnvoyes := SalesExp.Count;

    end;



}