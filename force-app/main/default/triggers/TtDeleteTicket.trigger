/*trigger TtDeleteTicket on Service_Ticket__c (after delete) {
    String customerName = '';
    for(Service_Ticket__c sc:trigger.old){
        customerName = sc.Customer__c;
        Messaging.SingleEmailmessage email= new Messaging.SingleEmailmessage();
                email.setToAddresses(new string[] {'sankaradithya6767@gmail.com'});
                email.setSubject('Account Deleted Successfully');
                email.setPlainTextBody('The follwing accout has been deleted:'+customerName);
                Messaging.sendEmail(new Messaging.SingleEmailmessage[] {email});
                system.debug('delete trigger done');

    }

}*/

trigger TtDeleteTicket on Service_Ticket__c (after delete) {

    List<Id> customerIds = new List<Id>();

    for(Service_Ticket__c sc : Trigger.old){
        if(sc.Customer__c != null){
            customerIds.add(sc.Customer__c);
        }
    }

    Map<Id, Account> customerMap = new Map<Id, Account>(
        [SELECT Id, Name, Email__c 
         FROM Account 
         WHERE Id IN :customerIds]
    );

    for(Service_Ticket__c sc : Trigger.old){

        if(customerMap.containsKey(sc.Customer__c)){

            Account cust = customerMap.get(sc.Customer__c);

            Messaging.SingleEmailMessage email = new Messaging.SingleEmailMessage();

            email.setToAddresses(new String[] {cust.Email__c});
            email.setSubject('Ticket Deleted As no further action');
            email.setPlainTextBody('The following account ticket has been deleted: ' + cust.Name);

            Messaging.sendEmail(new Messaging.SingleEmailMessage[] {email});

        }
    }
}