pageextension 50003 SalesShipmentUpdateEC
    extends "Posted Sales Shipment - Update"
{
    layout
    {
        modify("Shipping Agent Code")
        {
            Visible = false;
        }
        modify("Shipping Agent Service Code")
        {
            Visible = false;
        }
        addlast(Content)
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
}


