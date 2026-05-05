@isTest
public class CaseInsertTriggerTest {

    @isTest
    static void testCaseCreatedOnAccountInsert() {
        
        // Step 1: Create test Account
        Account acc = new Account(
            Name = 'Test Account'
        );
        
        Test.startTest();
        insert acc;   // This fires the trigger
        Test.stopTest();
        
        // Step 2: Fetch related Case
        List<Case> caseList = [
            SELECT Id, Origin, Status, AccountId
            FROM Case
            WHERE AccountId = :acc.Id
        ];
        
        // Step 3: Assertions
        System.assertEquals(1, caseList.size(), 'One Case should be created');
        System.assertEquals('Phone', caseList[0].Origin);
        System.assertEquals('New', caseList[0].Status);
        System.assertEquals(acc.Id, caseList[0].AccountId);
    }
}