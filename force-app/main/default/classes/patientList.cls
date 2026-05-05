public class patientList {
    public static List<Sufferer__c> getSuffereList(){
        return[SELECT Id, Name, DOB__c, Phone__c FROM Sufferer__c LIMIT 2];
    }

}