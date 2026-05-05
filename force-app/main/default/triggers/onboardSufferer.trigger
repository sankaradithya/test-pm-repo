trigger onboardSufferer on Sufferer__c (before insert) {
    for (Sufferer__c pat : trigger.new){
        if(pat.Policy_Number__c == null){
            	pat.Insurance_provider__c = 'Need to create one';
            pat.Patient_Onboarded__c = true;
        }
    }

}