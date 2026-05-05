trigger caseCreation on CustomOpportunity__c (after update) {
    list<Case> caseAfterUpdate = new List<Case>();
    for (CustomOpportunity__c co : Trigger.new){
        CustomOpportunity__c oldCo = Trigger.oldMap.get(co.Id);
        
        // Condition: Case should be created only when Revenue__c changes
        if (co.Revenue__c != oldCo.Revenue__c) {
             caseAfterUpdate.add(new Case(
             Subject = 'Revenue Updated: ' + co.Name,
                Description = 'The Revenue was changed from "' + oldCo.Revenue__c + '" to "' + co.Revenue__c + '"',
                Origin = 'System',
                CustomOpportunity__c = co.Id  // Lookup field on Case (example)
             ));
        }
        
    }
     if (!caseAfterUpdate.isEmpty()) {
        insert caseAfterUpdate;
    }
        
}