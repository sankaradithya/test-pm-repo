public class devCollections {

    public static void collectionMethod(){
        // List - An ordered collection, allowing duplicate values, index -0
        
        //Syntax -- List<dataType> listName = new List<dataType>();
        List<String> contactNames = new List<String>();
        
        contactNames.add('sankar');
        contactNames.add('tarun');
        contactNames.add('amala');
        contactNames.add('sankar');
        
        for(Integer i =0; i<contactNames.size(); i++ ){
            system.debug('index: '+ i);
            system.debug('contact name: '+contactNames[i]);
            
        }
        
        //set - Unorder collection, it don't allow duplicates
        Set<String> emailSet = new Set<String>();
        
        emailSet.add('tarun@gmail.com');
        emailSet.add('sankar@gmail.com');
        emailSet.add('amala@gmail.com');
        emailSet.add('tarun@gmail.com');
        
        for(String email:emailSet){
            system.debug('email set: '+email);
        }
        
        //map - key value pair, keys are unique 
       // syntax Map<dataType, dataType> mapName = new Map<dataType, dateType>();
       
        Map<Id, String> accountMap = new Map<Id, String>();
        
        accountMap.put('001gL00000YiuSmQAJ', 'Accenture');
        accountMap.put('001gL00000XyQELQA3', 'CTS');
        
        for(Id accId:accountMap.keySet()){
            
            system.debug('Account Id: '+accId);
            system.debug('Account Name: '+accountMap.get(accId));
        }
        
        
        
        
    }

}