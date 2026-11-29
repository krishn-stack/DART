// Inheritance

/*class SomeClass{
  int speed = 15;

  void accelerate(){
    speed += 30;
  }

}*/

class Vehicle{
  int speed = 10;
  bool isEngineWorking = false;
  
  // @override
  void accelerate(){
    speed +=10;
  }
}

class Car extends Vehicle{
  int numberOfWheels = 4;
  
  void printWheels(){
    print(numberOfWheels);
  }

  @override 
  void accelerate(){
    super.accelerate();
    super.isEngineWorking = true;
  }

}

class Truck extends Vehicle{
  int numberOfWheels = 8;
  
  void printWheels(){
    print(numberOfWheels);
  }
}

void main(){
  Car DZire = new Car();
  print(DZire.speed);
  print(DZire.numberOfWheels);
  print(DZire.isEngineWorking);
  
  Truck Eicher = new Truck();
  print(Eicher.speed);
  print(Eicher.numberOfWheels);
  print(Eicher.isEngineWorking);

  Vehicle car = new Car();
  print((car as Car).numberOfWheels);    // Vehicle is parent class of Car, but dont have attribute named: numberOfWheels, so you can't access it w/o as keyword.
  
  DZire.accelerate();
  print(DZire.speed);

}


// ---------------------------------------------------------------------------------------------------------------------------------------------------------



// Implements: whenever we implement a class on another class, we need to @override each attribute to that class that implemented a class

class OtherClass{
  
  int numberOfWheels = 10;
  bool isEngineWorking = false;
  bool isLightOn = true;

}

/*class Vehicle{
  int numberOfWheels = 10;
  bool isEngineWorking = false;
  bool isLightOn = true;

  void accelerate(){
    print("Accelerating!!");
  }
}*/

class Vehicle{

  void accelerate(){
    print("Accelerating!!");
  }

}

class Car extends OtherClass implements Vehicle{

  @override
  void accelerate(){
    print(isEngineWorking);
    print(isLightOn);
    print(numberOfWheels);
  }

}

/*class Car implements Vehicle{

  @override
  int numberOfWheels = 4;
  
  @override
  bool isEngineWorking = true;

  @override
  bool isLightOn = true;

  @override
  void accelerate(){
    print("Accelerating the car!!");
  }

}*/

class Truck implements Vehicle{
  @override
  int numberOfWheels = 6;
  
  @override
  bool isEngineWorking = true;

  @override
  bool isLightOn = true;

  @override
  void accelerate(){
    print("Accelerating the truck!!");
  }

}

void main(){

  Car DZire = new Car();
  DZire.accelerate();

}


//----------------------------------------------------------------------------------------------------------------------------------------------------------------------


// Abstract Class: abstract class can be extended as well as implemented but functions are needed to be @override, which was not the case when we were extending a normal class but with abstract class, it is the case.
// However, attributes need not to be overridden in case of extends, they can be used as it is but with implements it is needed to be @override

abstract class Vehicle{
  void accelerate();
}

class Car implements Vehicle{       // or class Car extends Vehicle

  @override 
  void accelerate(){
    print('accelerating');
  }

}

void main(){

  Car DZire = new Car();
  DZire.accelerate();

}