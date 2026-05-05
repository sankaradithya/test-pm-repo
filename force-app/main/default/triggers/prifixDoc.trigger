trigger prifixDoc on Lead (before insert) {
    for(Lead newLead : Trigger.new){
        newLead.LastName = 'Doctor' +Lead.LastName;
    }

}