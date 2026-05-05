public class soqlFetch {
    public static void fetchAccount(){
        list<Sufferer__c>sufferer = [SELECT Id, Weight__c, Height__c, BMI__c, Patient_Onboarded__c, Age__c,
                                     Name from Sufferer__c WHERE BMI__c > 20 AND BMI__c< 30];
         for(Sufferer__c suf:sufferer)
         {
             System.debug('Name:' + suf.name);
             System.debug('BMI:' + suf.BMI__c);
         }
    }

}