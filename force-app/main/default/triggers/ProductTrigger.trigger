trigger ProductTrigger on Product__c (before insert) {
    for (Product__c prod : Trigger.new) {
        if (prod.Price__c == null) {
            prod.Price__c = 100;
        }
    }
}