trigger caseInsert on Account (after insert) {
    List<Case>createCase = new list <Case>();
    
    for (Account accNew : Trigger.new)
    {
    case c = new case();
    
    c.Origin = 'Phone';
    c.Status = 'New';
    c.AccountId = accNew.id;
        
    createCase.add(c);
    }
    {
        insert createCase;
    }
    

}