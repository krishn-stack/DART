// Object: the base class for all DART objects except NULL


mixin Jump{              // mixin doesn't establish parent-child relationship
  int jumping = 10;
}

mixin Scream{           // on keyword: 'mixin Scream on Object'. this is the default which allows you to apply mixin anywhere on any object. But 'on' keyword can restrict it to use mixin on specific object mentioned.
  bool isScreaming = false;
}

// can have multiple mixins using with keyword
class Animal with Jump, Scream{     // with similar to extends but mixin can only be used in with keyword
  void fn() {
    print(jumping);
    print(isScreaming);
  }
}

class Cat extends Animal{
  void func(){
    print(jumping);
    print(isScreaming);
  }
}

void main(){
  //mixin:  it mixes in
  Animal animal = new Animal();
  animal.fn();

  Cat cat = new Cat();        // Cat extends from Animal class which has mixin properties. Therefore, Cat class can also use them.
  cat.func();
}
