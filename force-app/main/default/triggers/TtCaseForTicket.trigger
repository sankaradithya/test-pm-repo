trigger TtCaseForTicket on Service_Ticket__c (after insert) {
    List<case> caseList = new List<case>();
    for(Service_Ticket__c st:Trigger.new){
        case c = new case();
        c.Status = 'New';
        c.Origin = 'Phone';
        c.AccountId = st.Customer__c;
        c.Subject = 'New case for ticket';
            caseList.add(c);  
    }
    insert caseList;
}