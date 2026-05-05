public class loops {

    public static void listFruits(){
        list<String> fruits = new List<String>();
        fruits.add('Apple');
        fruits.add('orange');
        fruits.add('mango');
        fruits.add('strawberry');
        fruits.add('pineapple');
/*Traditional for loop*/
       integer size = fruits.size();
        for(integer i=0; i < size; i++ )
        {
        String fruitName = fruits.get(i);
            System.debug(fruitName);
        }	
/*iteration for loop*/
        for(String fruitsIteration : fruits){
        system.debug(fruitsIteration);
            }
    }
    
}