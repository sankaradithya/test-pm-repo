@isTest
private class TtCaseForTicketTest {
@isTest
    static void ticketCreation(){
        Account acc = new Account(Name = 'Test Account');
        insert acc;
        Service_Ticket__c st = new Service_Ticket__c(Name = 'Test Ticket',  Customer__c = acc.Id, Priority__c = 'Low', Status__c = 'New');
        Test.startTest();
        insert st;
        Test.stopTest();
        List<Case> caseList = [SELECT Id, AccountId, Status, Origin 
                               FROM Case 
                               WHERE AccountId = :acc.Id];
        
        System.assertEquals(1, caseList.size());
        System.assertEquals('New', caseList[0].Status);
        System.assertEquals('Phone', caseList[0].Origin);

    }
}