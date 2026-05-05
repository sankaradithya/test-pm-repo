trigger helloFld on Account (before insert) {
    for (Account accNew : Trigger.new){
        accNew.Hello__c = accNew.Name;
    }

}