@isTest
private class AccountContactTest {
    
    @isTest
    static void testPrimaryContactCreation(){
        
        Account a = new Account(Name = 'Jan2026');
        
        Test.startTest();
        insert a;
        AccountContact.createPrimaryContacts(new List<Account> {a});
        Test.stopTest();
        
               
        }

}