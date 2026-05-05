/*public class accountCreation {
    public static void createAcc(){
        list<Account> accList = new list<Account>();
        for(integer i = 1; i<=5; i++){
            Account acc = new Account();
            acc.name = i+'Kumar';
            accList.add(acc);
        }
        insert accList;
    }
}*/

public class accountCreation {
        public static void createAcc(){
                list<string> contList = new list<string>();
                        contList.add('sankar');
            contList.add('Vikram');
        for(integer i = 0; i<contList.size(); i++){
            System.debug('Name'+ contList[i]);
          
        }
    }
}