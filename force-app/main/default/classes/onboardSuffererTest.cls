@isTest
private class onboardSuffererTest {
    @isTest static void testOnboardedSufferer(){
        Sufferer__c pats = new Sufferer__c(Name = 'Oliver', Weight__c = 70, Height__c = 1.8, DOB__c = Date.newInstance(2004, 1, 1));
        
        Test.startTest();
        insert pats;
        Test.stopTest();
        
         Sufferer__c insertedPat = [
            SELECT Id, Insurance_provider__c, Patient_Onboarded__c
            FROM Sufferer__c
            WHERE Id = :pats.Id LIMIT 1
        ];
        
        System.assertEquals('Need to create one', insertedPat.Insurance_provider__c);
        System.assertEquals(true, insertedPat.Patient_Onboarded__c);
    }

}