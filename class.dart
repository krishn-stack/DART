// Class: classes are blueprint or templates for creating objects
// Dart doesn't permit constructor overloading (i.e. No 2 constructors can have same name)
// Dart looks for null-safety, Instance variables need to be initialized before the body of the constructor runs

class Cookie{  // Pascal Case
  
  // Class Instance Variables
  String? shape;   
  double? size;

  Cookie(String shape, double size){
    this.shape = shape;
    this.size = size;
    print("'this' constructor is created!!");
    baking();
  }

  /*
  Cookie(this.shape, this.size){         // Parameterized Constructor, either this or this: Cookie(this.shape, this.size);
     print("Constructor created!");
     // can execute any function present in the constructor which is present in the class.
  }*/
  
  // methods
  void baking(){
    print("Your cookie of $shape shape and $size cm is baking right now.");
  }
  bool isCooling(){
    return false;
  }

  // private variables: private to a file and not to a class.
  //int height = 0;        //public variable
  int _height = 0;       // private variable is created by adding _ in the start of variable. Dart doesn't have private keyword.


  // Getters
  int get height{            // int get height => _height;  This helps in getting the value height in an outer file, this is a read-only value.
    return _height;
  }

  // Setters
  set setHeight(int h){    // don't have return value
    _height = h;
  }

}

/*
// Static: No need to create objects, attributes can directly be called out of the class using the class name, here constructors are not called.

class Constants{

  // Static Variables
  static String greeting = 'Hello, how are you?';
  static String bye = 'Bye';

  // Static Functions
  static int giveSomeValue(){
    return 10;
  }

}

void main(){
  //Constants constant = new Constants();
  print(Constants.greeting);        // Static access
  print(Constants.bye);
  print(Constants.giveSomeValue());
  
}
*/


void main(){
  // Cookie Class

  Cookie cookie = new Cookie('Rectangle', 15.2);    // created a new object of class Cookie, so we don't need to again and again instantiate the class Cookie.
  print(cookie);                   // Instance of 'Cookie'.  Tells that class Cookie has been instantiated.
  print('${cookie.size} cm');      // Access any attribute of class Cookie
  print('${cookie.shape}');
  cookie.baking();                 // Access methods having void return type 
  print(!cookie.isCooling());      /* Access methods having some return type. ! is used to flip any bool return type. This line prints true as
                                        isCooling returning false. Bool value flipped. */

  final isCookieCooling = cookie.isCooling();
  print(isCookieCooling);

  // Modifying the attributes of the Cookie
  cookie.shape = 'Square';

  cookie.size = (cookie.size ?? 0) + 100;             // cookie.size += 100; This statement works perfectly if size was double, but we assigned as double? , so cookie.size can be null, so Dart prevents adding to a null value. Therefore, we check for null.

  print('Size of the Cookie: ${cookie.size} cm');
  print('Shape of the Cookie: ${cookie.shape}');
                                      
  print(cookie.height);

  cookie.setHeight = 15;   // setter is written like a function but isn't one, can't call like: cookie.setHeight(15);
  print(cookie.height);
  

}