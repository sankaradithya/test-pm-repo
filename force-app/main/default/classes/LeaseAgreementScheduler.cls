global class LeaseAgreementScheduler implements Schedulable {

    global void execute(SchedulableContext sc) {
        LeaseAgreementScheduler.sendExpiryEmails();
    }

    public static void sendExpiryEmails() {

        Date today = Date.today();
        Date oneMonthBefore = today.addDays(30);
        Date oneDayBefore = today.addDays(1);

        List<Lease_Agreement__c> agreements = [
            SELECT Id,
                   End_Date__c,
                   Tenant__r.Email__c,
                   Tenant__r.Name,
                   Property__r.Name
            FROM Lease_Agreement__c
            WHERE End_Date__c = :oneMonthBefore
               OR End_Date__c = :oneDayBefore
        ];

        List<Messaging.SingleEmailMessage> emails = new List<Messaging.SingleEmailMessage>();

        for (Lease_Agreement__c ag : agreements) {

            if (ag.Tenant__r.Email__c == null) continue;

            Messaging.SingleEmailMessage mail = new Messaging.SingleEmailMessage();

            mail.setToAddresses(new String[] { ag.Tenant__r.Email__c });

            // Decide subject based on date
            if (ag.End_Date__c == oneMonthBefore) {
                mail.setSubject('Lease expiring in 30 days');
                mail.setPlainTextBody(
                    'Hi ' + ag.Tenant__r.Name +
                    ', your lease for property ' + ag.Property__r.Name +
                    ' will expire in 30 days.'
                );
            }

            if (ag.End_Date__c == oneDayBefore) {
                mail.setSubject('Lease expiring tomorrow');
                mail.setPlainTextBody(
                    'Hi ' + ag.Tenant__r.Name +
                    ', your lease for property ' + ag.Property__r.Name +
                    ' will expire tomorrow.'
                );
            }

            emails.add(mail);
        }

        if (!emails.isEmpty()) {
            Messaging.sendEmail(emails);
        }
    }
}