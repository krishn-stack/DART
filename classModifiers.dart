//abstract class Animal{}      // when abstract class is there, if we don't write all the cases of class Animal, it wont give error and don't show any output too as it wasn't handled.

// Therefore, a keyword 'sealed' was introduced which gives error if you dont initialize all the cases of class Animal in the Switch case.

// 1. sealed class Modifier:
sealed class Animal{}    // sealed class is similar to abstract class as with this you cannot instantiate the Animal class too, same as in abstract.
                         // sealed is used only for direct subtypes not for derived ones.
                         // this is only for classes that instantiate in the same file or library, not for in other files.

class Human implements Animal{}

class Dog implements Animal{}

class Cat extends Animal{}


// 2. final class Modifier: similar to as abstract class but can be instantiated
final class Animal{}    // in main(), Animal anim = new Animal(); => permitted. Not the case in abstract/sealed.

// 3. base class Modifier: cannot be implemented but extended.
base class Animal{}

// any class extending base, final class must be either one of them: base, final or sealed.


// 4. interface class Modifier: can be implemented but not extended.
abstract interface class Animal{}   // True interface class because if we just write 'interface class Animal', it isn't a true interface coz it's constructor can be constructed.

// 5. mixin class Modifier:
mixin class Animal{}
class Human with Animal{}



void main(){
  Animal animal = new Cat();

  switch(animal){
    case Dog(): print('dog');
    case Cat(): print('cat');
    case Human(): print('human');
  }


}