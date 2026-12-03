pageextension 70020 pageextension70020 extends "Posted Sales Shipment"
{
    layout
    {

        addafter("No. Printed")
        {
            field("Nombre de palette"; "Nombre de palette")
            {
            }
            field("Nombre de colis"; "Nombre de colis")
            {
            }
        }
        addafter("Promised Delivery Date")
        {
            field("Order Date"; "Order Date")
            {
            }
            field("Raison retard"; "Raison retard")
            {

            }
        }
        addafter(Billing)
        {
            Group(Echantillons)
            {
                field("Cout echantillon - Produits"; "Cout echantillon - Produits")
                {

                }
                field("Cout echantillon - Transport"; "Cout echantillon - Transport")
                {

                }
                field("Resultat echantillon"; "Resultat echantillon")
                {

                }

                field("Commentaire retour echantillon"; "Commentaire retour echantillon")
                {

                    MultiLine = true;
                }

            }
        }
    }
    actions
    {
        modify("&Track Package")
        {
            Visible = false;
        }
        addafter(CertificateOfSupplyDetails)
        {
            action("Confirmer les palettes")
            {
                Caption = 'Confirmer les palettes';
                RunPageMode = View;

                trigger OnAction()
                var
                    dlg: Dialog;
                    NbrPal: Integer;
                    NbrColis: Integer;
                    P50082: Page AskPal;
                begin

                    P50082.setExp("No.");
                    P50082.RunModal;
                end;
            }
        }
        addafter("&Track Package")
        {
            action("Traca viandes")
            {

                trigger OnAction()
                var
                    PTraca: Page "Item TracingEC";
                begin
                    PTraca.TrackEXV("No.");
                    PTraca.Run;
                end;
            }
            action("Tracabilité ATC")
            {

                trigger OnAction()
                var
                    edi: Codeunit EDI;
                begin
                    edi.ATC(Rec."No.");
                end;
            }
        }
        addafter("&Print")
        {
            action("Envoyer à l'impression")
            {
                Caption = 'Envoyer à l''impression';
                Image = PrintForm;

                trigger OnAction()
                var
                    sessionId: Integer;
                begin
                    StartSession(sessionId, CODEUNIT::"Print EXV", CompanyName, Rec);
                end;
            }
            action("FichesPalettes")
            {
                Caption = 'Palettes expédition';


                trigger OnAction()
                var
                    PFicheExpe: Page "Palettes expedition";
                    Pal: Record Pallet;
                begin
                    PFicheExpe.setExpedition("No.");
                    Pal.Reset;
                    Pal.SetRange("Outbound Document No.", "No.");
                    Pal.SetRange(Type, Pal.Type::Expedition);
                    PFicheExpe.SetTableView(Pal);
                    PFicheExpe.Run;
                end;
            }
        }
        addafter("&Print_Promoted")
        {
            actionref(SendToPrinter; "Envoyer à l'impression")
            { }
            actionref(FichePalet_promoted; FichesPalettes)
            { }
        }
        modify("&Print_Promoted")
        {
            Visible = false;
        }
        modify("&Navigate_Promoted")
        {
            Visible = false;
        }
        modify("Update Document_Promoted")
        {
            Visible = false;
        }
        modify(PrintCertificateofSupply_Promoted)
        {
            Visible = false;
        }
        modify(CertificateOfSupplyDetails_Promoted)
        {
            visible = false;
        }

    }

    var
        UserSetup: Record "User Setup";

    trigger OnOpenPage()
    begin
        //AB6.SEC
        if (UserSetup.Get(UserId)) and (UserSetup."Location Filter" <> '') then begin
            FilterGroup(2);
            SetFilter("Location Code", UserSetup."Location Filter");
            FilterGroup(0);
        end;

        //CTD FND 17/05/2013: Ajout d'un filtre sur le centre de gestion.
        if (UserSetup.Get(UserId)) and (UserSetup."Resp. Centrer Filter" <> '') then begin
            FilterGroup(2);
            SetFilter("Salesperson Code", UserSetup."Resp. Centrer Filter");
            FilterGroup(0);
        end;
        //CTD//

        //SetSecurityFilterOnRespCenter;

    end;
}

