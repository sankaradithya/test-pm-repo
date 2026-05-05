public class whileLoop {
    public static void whileFruits(){
         list<String> fruits = new List<String>();
        fruits.add('Apple');
        fruits.add('orange');
        fruits.add('mango');
        fruits.add('strawberry');
        fruits.add('pineapple');
        integer size = fruits.size();
integer i = 0;
while (i < size){
String fruitNaam = fruits.get(i);
    System.debug(fruitNaam);
    i++;

        }
    }
}