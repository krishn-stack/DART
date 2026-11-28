void main(){
  /* Syntax
  <datatype> <variable_name> = value; */

  // int, double, String, bool, List, Map, Set, dynamic

  //String firstValue = '302';
  //String secondValue = '51.1';

  //print(firstValue);
  //print(secondValue);
  //print(firstValue + secondValue);
  //print(firstValue - secondValue);
  // print(firstValue * secondValue);
  
  // Dynamic variable: can take any type of value (int, double, String, bool, List, Map, Set)
  // Not always preferable to use dynamic variables, as it can lead to unexpected behavior and errors in your code. It's better to use specific data types whenever possible.

  // int firstValue = 10;
  // print(firstValue);
  
  // String a = 'hello';
  // print(a*3);

  // String greeting = 'Hello World';
  // print(greeting);

  // concatenation using + operator is not recommended in Dart, as it can lead to performance issues and make the code less readable.
  // greeting = greeting + ' Krishna';

  /* String interpolation: allows you to embed expressions inside string literals using the ${} syntax.
  greeting = '${greeting.length} Krishna';
  greeting = '\$12';
  greeting = '''cwnncwo
                nnwcnwcn
                 jw cjw
             ''';
  print(greeting); 
  */

  /* Syntax: 
  var, final, const  <variable_name> = value; */

  // var someValue1 = '10';  // var assigned datatype for someValue to String, now it can't be converted to int as it was the case of dynamic
  //someValue = 20;
  
  /*
  final someValue2 = '10';
  const someValue3 = '10';
*/

  //print(someValue1);
  

  //someValue1 = '10001';
  // var is mutable

  //someValue2 = '10001';  // final variable can't be reassigned, it can only be assigned at-most once, so this line will throw an error
  //someValue3 = '10001';  // const variable can't be assigned a value, it is a constant.
  // final, const are immutable

  /*
  final someValue2 = DateTime.now();  // final variable can be assigned a value at runtime (runtime constant) and only once

  const someValue3 = 10;  // const variable must be assigned a value at compile time (compile time constant), we need to know the value from before running the program

 print(someValue2);
  print(someValue3);
  print(' ------ ');
*/


// Optional Variables: A variable that can hold a null value, meaning it may or may not have a value assigned to it. In Dart, you can declare an optional variable by using the '?' symbol after the data type (String, int, double, etc.). For example: 


  String? optionalValue; // This variable can hold an int value or be null

  //String? optionalValue = null;  // This is the another way to declare an optional variable but it is redundant as it is already null by default
  
  print(optionalValue); // Output: null

  optionalValue = '42'; // Assigning a value to the optional variable
  print(optionalValue!.length); // Output: 42
  // ! is used to tell the compiler that the variable is not null at this point, so it can safely access its properties or methods. This ! works like if it is not null then access the property or method. It is called null assertion operator.
  
  optionalValue = null;
  print(optionalValue?.length);
  // ? is used to tell the compiler that the variable may be null at this point, so it should only access its properties or methods if it is not null. This ? works like if it is not null then access the property or method, otherwise return null. It is called null aware operator.

 print(optionalValue?.length ?? 0);
  // ?? is used to provide a default value in case the variable is null. This ?? works like if it is not null then access the property or method, otherwise return the default value. It is called null coalescing operator.
  
}