public class CreateObj {
    public static void createCourse(){
        Course__c c = new Course__c();
        c.Name = 'Apex';
        insert c;
    }
}