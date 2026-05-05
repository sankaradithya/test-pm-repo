public class NewTest {
    Public void mathMethods(){
        integer a = 7;
        integer d = -4;
        double b = 9.9;
        string c = '5';
       
        System.debug(integer.valueOf(c) + a);
        System.debug(a.toString());
        System.debug(math.abs(d));
        System.debug(math.round(b));
        System.debug(math.floor(b));
        System.debug(math.ceil(b));
        System.debug(math.pow(a, d));
        System.debug(math.min(d, b));
        System.debug(math.max(9, 0));     
               
    }
    public void stringMethods() {
        String name='Adithya';
String name2=' Anatoly,Adam,K ';

System.debug(name.length());
System.debug(name.toLowerCase());
System.debug(name.toUpperCase());
System.debug(name.substring(0, 5));
System.debug(name.replace('Adithya', 'Sankar'));

System.debug(name2.contains('to'));
System.debug(name2.trim());
System.debug(name2.split(','));
        
    }
    public void dateMethods(){
        Date f = Date.today();
        Date g = Date.newInstance(2025, 09, 05);
        System.debug(f);
        System.debug(g);
        System.debug(g.addDays(7));
        
        
    }

}