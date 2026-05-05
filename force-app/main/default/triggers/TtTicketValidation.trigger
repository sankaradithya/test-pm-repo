trigger TtTicketValidation on Service_Ticket__c (before insert, before update) {
    for (Service_Ticket__c st:Trigger.new){
        if (st.SLA_Due_Date__c < Date.today()){
            st.addError('Due Date cannot be past date');
        }
    }

}