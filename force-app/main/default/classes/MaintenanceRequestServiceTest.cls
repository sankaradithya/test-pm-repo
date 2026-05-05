@isTest
public class MaintenanceRequestServiceTest {

    @isTest
    static void testVendorAssignment() {

        // Create vendors
        List<Vendor__c> vendors = new List<Vendor__c>();

        for (Integer i = 1; i <= 3; i++) {
            vendors.add(new Vendor__c(Name = 'Vendor ' + i));
        }
        insert vendors;

        // Create requests
        List<Maintenance_Request__c> requests = new List<Maintenance_Request__c>();

        for (Integer i = 1; i <= 5; i++) {
            requests.add(new Maintenance_Request__c(
                Name = 'Request ' + i,
                Status__c = 'Open'
            ));
        } // ✅ loop properly closed

        insert requests;

        // Verify
        List<Maintenance_Request__c> result = [
            SELECT Vendor__c FROM Maintenance_Request__c
        ];

        for (Maintenance_Request__c r : result) {
            System.assertNotEquals(null, r.Vendor__c);
        }
    }
}