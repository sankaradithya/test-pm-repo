public class devBatch {
   public static void showData(){
        // Primitive Data Types
        
        Integer age = 25;
        String name = 'dev batch';
        Boolean isActive = true;
        Decimal salary = 25000.00;
       Datetime nowDt = Datetime.now();

        
        system.debug(age+' years old');
        system.debug(name+' is my name');
        system.debug(isActive+ ' is my name');
        system.debug(salary);
        system.debug(nowDt);
        
        //execute
        //PDataTypes.showDataTypes();
   
    }

}