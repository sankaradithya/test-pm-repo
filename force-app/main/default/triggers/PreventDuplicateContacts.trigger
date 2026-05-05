trigger PreventDuplicateContacts on Contact (before insert, before update) {
///lect all non-null emails from the incoming contacts
 Set<String> emailSet = new Set<String>();
 for(Contact con : Trigger.new) {
 if(con.Email != null) {
 emailSet.add(con.Email.toLowerCase());
 }
 }
 if(emailSet.isEmpty()) return;
 // Query existing Contacts with same email
 Map<String, Contact> existingContacts = new Map<String,
Contact>();
 for(Contact c : [
 SELECT Id, Email
 FROM Contact
 WHERE Email IN :emailSet
 ]) {
 existingContacts.put(c.Email.toLowerCase(), c);
 }
 // Compare and throw error if duplicate
 for(Contact con : Trigger.new) {
 if(con.Email != null &&
existingContacts.containsKey(con.Email.toLowerCase())) {
 con.addError('A Contact with this Email already exists:' + con.Email);
 }
 } 

}