public class AccountContact{
    public static void createPrimaryContacts(List<Account> accounts) {
        List<Contact> contacts = new List<Contact>();

        for(Account acc : accounts){
            contacts.add(new Contact(
                LastName = acc.Name,
                AccountId = acc.Id,
                Email = acc.Name + '@gmail.com'
            ));
        }

        insert contacts;
    }
}