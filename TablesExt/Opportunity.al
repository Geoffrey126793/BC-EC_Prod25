tableextension 50102 OpportunityEC extends Opportunity
{
    fields
    {
        field(50001; DescriptionEC; Text[2048])
        {
            Caption = 'Description';
        }
        field(50002; StatusEC; Option)
        {
            OptionMembers = "En cours",Gagné,Perdu;
            Caption = 'Status';

        }
        modify("Sales Cycle Code")
        {
            trigger OnAfterValidate()
            var
                Opp_entry: record "Opportunity Entry";
                SalesCycle: record "Sales Cycle Stage";
                EntryNo: Integer;
            begin
                Opp_entry.RESET;
                IF Opp_entry.FINDLAST THEN
                    EntryNo := Opp_entry."Entry No."
                ELSE
                    EntryNo := 0;
                SalesCycle.RESET;
                Salescycle.SETRANGE("Sales Cycle Code");
                IF SalesCycle.FINDSET then
                    repeat
                        EntryNo += 1;
                        Opp_entry.RESET;
                        Opp_entry.INIT;
                        Opp_entry."Entry No." := EntryNo;
                        Opp_entry.Validate("Opportunity No.", Rec."No.");
                        Opp_entry.Validate("Sales Cycle Code", Rec."Sales Cycle Code");
                        Opp_entry.Validate("Sales Cycle Stage", SalesCycle.Stage);
                        Opp_entry.VALIDATE("Salesperson Code", Rec."Salesperson Code");
                        if (SalesCycle."Activity Code" = 'RESPONSABL') then
                            Opp_entry.VALIDATE("Salesperson Code", '52');
                        Opp_entry.INSERT;
                    until SalesCycle.NEXT = 0;
            end;

        }
    }
    trigger OnAfterInsert()
    var
        job: record Job;
    begin
        job.INIT;
        job."No." := Rec."No.";
        job.INSERT;
    end;



}