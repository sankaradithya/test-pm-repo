trigger OppDeletVali on CustomOpportunity__c (before delete) {
    for(CustomOpportunity__c cOpp: Trigger.old)
    {
        if(cOpp.Important__c == true)
        {
            cOpp.addError(Label.myCustomlable);
        }
    }
}