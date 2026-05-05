public class assignment {
    public static void fetchDetails(){
        list<Account>accs = [Select Id, Name from Account];
        for(Account acc : accs)
        {
            system.debug(acc);
        }
    }

}