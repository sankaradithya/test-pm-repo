trigger TtMailOnAcc on Account (after insert) {
    for(Account acc:trigger.new){
          Messaging.SingleEmailMessage email = new Messaging.SingleEmailMessage();

            email.setToAddresses(new String[] {acc.Email__c});
            email.setSubject('New Account created');
            email.setPlainTextBody('The following account ticket has been Created: ' + acc.Name);

            Messaging.sendEmail(new Messaging.SingleEmailMessage[] {email});

    }

}