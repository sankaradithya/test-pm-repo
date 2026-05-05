public class updateEmail {

    public static void updateContactEmail() {

        // Retrieve 5 existing Contacts
        List<Contact> contactList = [
            SELECT Id, Email
            FROM Contact
            WHERE Email = null
        ];

        // Update Email using for-each loop
        for (Contact con : contactList) {
            con.Email = 'test@gmail.com';
        }

        // Perform DML update
        update contactList;
    }
}