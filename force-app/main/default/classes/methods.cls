public class methods {
    string name = 'Sankar'; //The default access modifier is private so this cannot be accesed outside the class
    Integer age = 24;
    public string greetings(){
        string name = 'Adithya';
        Integer age = 24;
        system.debug('this will be executed before the anonymous window statement gets executed as e dont need to call the debug statement sepeately');
        return 'Hello '+name+', your age is '+age ;
    }
    
    Public integer additionMethod(Integer a, Integer b)//parameters
    {
        return a+b;
    }
}