trigger TtTicketDltValidation on Service_Ticket__c (before delete) {
    for(Service_Ticket__c st:Trigger.old){
        if(st.Status__c != 'Closed'){
            st.addError('Ticket is still not closed');
        }
    }

}