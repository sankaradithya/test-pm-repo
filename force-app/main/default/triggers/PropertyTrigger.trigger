trigger PropertyTrigger on Property__c (after insert, after update) {

    List<Task> taskList = new List<Task>();

    for (Property__c prop : Trigger.new) {

        // Case 1: On Insert → Tenant already assigned
        if (Trigger.isInsert && prop.Tenant__c != null) {

            Task t = new Task();
            t.Subject = 'Generate Lease Agreement';
            t.WhatId = prop.Id;
            t.OwnerId = UserInfo.getUserId();
            t.Status = 'Not Started';
            t.Priority = 'Normal';

            taskList.add(t);
        }

        // Case 2: On Update → Tenant assigned now (previously null)
        if (Trigger.isUpdate) {

            Property__c oldProp = Trigger.oldMap.get(prop.Id);

            if (oldProp.Tenant__c == null && prop.Tenant__c != null) {

                Task t = new Task();
                t.Subject = 'Generate Lease Agreement';
                t.WhatId = prop.Id;
                t.OwnerId = UserInfo.getUserId();
                t.Status = 'Not Started';
                t.Priority = 'Normal';

                taskList.add(t);
            }
        }
    }

    // Insert all tasks at once (bulk-safe)
    if (!taskList.isEmpty()) {
        insert taskList;
    }
}