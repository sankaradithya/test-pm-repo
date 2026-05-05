trigger DescriptionAcc on Acc__c (before insert) {
    for(Acc__c acc: Trigger.new){
        if(acc.Description__c == null){
            acc.Description__c = 'No decription was given by client';
        }
        
    }

}