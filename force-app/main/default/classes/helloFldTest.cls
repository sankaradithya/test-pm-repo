@isTest
public class helloFldTest {
    @istest
    static void fieldTest(){
    Account newAcc = new Account(Name = 'Testclass');
    
   Test.startTest();
    insert newAcc;
     Test.stopTest();   
Account insertedAcc = [SELECT Id, Name, Hello__c From Account where Id = :newAcc.Id LIMIT 1];
        
        System.System.assertEquals('Testclass', insertedAcc.Hello__c);
        
        }
   

}