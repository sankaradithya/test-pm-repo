public class MaintenanceRequestService {

    public static void assignVendor(List<Maintenance_Request__c> newRequests) {

        // Step 1: Get all vendors
        List<Vendor__c> vendors = [SELECT Id FROM Vendor__c];

        if (vendors.isEmpty()) return;

        // Step 2: Prepare count map (Vendor → number of active requests)
        Map<Id, Integer> vendorCount = new Map<Id, Integer>();

        for (Vendor__c v : vendors) {
            vendorCount.put(v.Id, 0);
        }

        // Step 3: Get existing active requests
        List<Maintenance_Request__c> existingRequests = [
            SELECT Vendor__c
            FROM Maintenance_Request__c
            WHERE Vendor__c != NULL
            AND Status__c IN ('Open', 'In Progress')
        ];

        // Count existing workload
        for (Maintenance_Request__c req : existingRequests) {
            if (vendorCount.containsKey(req.Vendor__c)) {
                Integer current = vendorCount.get(req.Vendor__c);
                vendorCount.put(req.Vendor__c, current + 1);
            }
        }

        // Step 4: Assign vendor with least workload
        for (Maintenance_Request__c newReq : newRequests) {

            Id selectedVendorId;
            Integer minCount = 999999;

            for (Id vId : vendorCount.keySet()) {
                if (vendorCount.get(vId) < minCount) {
                    minCount = vendorCount.get(vId);
                    selectedVendorId = vId;
                }
            }

            // Assign vendor
            newReq.Vendor__c = selectedVendorId;

            // Update count so next record is balanced
            vendorCount.put(selectedVendorId, minCount + 1);
        }
    }
}