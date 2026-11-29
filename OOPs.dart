/*class Animal{

  void sound(){
  print('Animal making sound.');
  }

}
*/

abstract class Animal{
  void sound();
}

class Cat extends Animal{

  @override
  void sound(){
    print('Cat making sound.');
  }

}

class Dog extends Animal{

  @override
    void sound(){
      print('Dog barking.');
    }

}



// Encapsulated class
class _Person{
  String _name;    //private variable, hidden from the outside world.

  void _getName();
}


void main(){
  /* Object Oriented Programming
  1. Polymorphism : ability of an object to take on many forms. Possible due to Inheritance and method overriding*/

    Animal cat = new Cat();     // Animal cat = new Animal();   Output: Animal making sound
    cat.sound();                // Here, the above line executed because Animal was not an abstract class.
    cat = new Dog();
    cat.sound();
    /*
    Cat cat = new Cat();
    cat.sound();
    Dog dog = new Dog();
    dog.sound();
    */

  /*
  2. Abstraction: Hides the internal features and only displayed the necessary ones*/
    Animal cat = new Cat();     // Cannot be Animal cat = new Animal();  coz abstract class cannot be instantiated.
    cat.sound();            
    Animal dog = new Dog();
    dog.sound();


  /*

  3. Inheritance

  4. Encapsulation: The bundling of data and methods into a single unit and the data is hidden from the outside world. It provides data protection and principle of data hiding.
  */

}


