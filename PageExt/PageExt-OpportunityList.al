pageextension 50001 OpportunitListEC extends "Opportunity List"
{
    layout
    {
        modify("Closed")
        { visible = false; }
        modify("Status")
        { visible = false; }
        modify("CurrSalesCycleStage")
        { visible = false; }
        modify("Campaign No.")
        { visible = false; }
        modify("Campaign Description")
        { visible = false; }
        modify("Sales Document Type")
        { visible = false; }
        modify("Sales Document No.")
        { visible = false; }
        modify("Estimated Closing Date")
        { visible = false; }
        modify("Estimated Value (LCY)")
        { visible = false; }
        modify("Calcd. Current Value (LCY)")
        { visible = false; }
        addafter("Calcd. Current Value (LCY)")
        {
            field(StatusEC; StatusEC)
            { }
        }
    }
    actions
    {
        modify(Statistics)
        { Visible = false; }
        modify("Postponed &Interactions")
        { Visible = false; }
        modify("T&asks")
        { Visible = false; }
        modify("Co&mments")
        { Visible = false; }
        modify("Show Sales Quote")
        { Visible = false; }
        modify("Opportunity")
        { Visible = false; }
        modify("CRMSynchronizeNow")
        { Visible = false; }
        modify("ManageCRMCoupling")
        { Visible = false; }
        modify("DeleteCRMCoupling")
        { Visible = false; }
        modify(CRMGotoOpportunity)
        { Visible = false; }
        modify("ShowLog")
        { Visible = false; }
        modify("Update")
        { Visible = false; }
        modify("Close")
        { Visible = false; }
        modify("Activate First Stage")
        { Visible = false; }
        modify("CreateSalesQuote")
        { Visible = false; }
        modify("Print Details")
        { Visible = false; }
        modify("Create &Interaction")
        { Visible = false; }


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