trigger TtCenterForRegion on Region__c (after update) {
    List<Service_Center__c> sc = new List<Service_Center__c>();
    Map<Id, Region__c> regWitSc = new Map<Id, Region__c>([Select Id, Name, (Select Id, Name FROM Service_Centers__r) 
                                                          FROM Region__c where id IN:Trigger.new]);
    
    for(Region__c reg:Trigger.new){
        if(regWitSc.get(reg.Id).Service_Centers__r.size() == 0){
            sc.add(new Service_Center__c(Name = 'New Service center'));
             }
    }

}