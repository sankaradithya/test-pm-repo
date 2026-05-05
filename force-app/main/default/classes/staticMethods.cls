public class staticMethods {
  //instance varaible
      String companyName = 'Salesforce';
        
    //static variable
    static String trainerName = 'prabhu';
    
    //final variable
       final Integer gst = 5;
    	
    public void variableTypes(){
               
        //local variable
        Integer duration = 30;

        system.debug(companyName);
        system.debug(trainerName);
        system.debug(gst);
        system.debug(duration);
        
        //execute
        //vTypes v = new vTypes();
		//v.variableTypes();
     
    }

}