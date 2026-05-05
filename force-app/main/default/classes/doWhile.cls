public class doWhile {
    public static void doFruits(){
         list<String> fruits = new List<String>();
        fruits.add('Apple');
        fruits.add('orange');
        fruits.add('mango');
        fruits.add('strawberry');
        fruits.add('pineapple');
        integer size = fruits.size();
        integer i = 0;
        do{
            String fruitNaam = fruits.get(i);
    System.debug(fruitNaam + 'Do not use');
            i++;
        }while (i < size);
    }

}