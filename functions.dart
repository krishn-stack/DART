String printName(){
  return 'Krishna R';
}

// if we want to return 2 values from a function
(int, String) printNameAndAge(){
  return (20, 'Krishna R');
}

void printNameAgeGreetings({required String name, required int? age, required String? greeting}){
  print(name);
}

void printStuff() => print("Hi bro!!"); // => operator used when only 1 statement to be executed in a function, just like the lambda in python.

void main(){

   int age; String name;
   (age, name) = printNameAndAge();
   print('$age, $name');

  var name = printNameAndAge();  // Doing so, we making a record and hence we need getter methods to access values of the record.
  
  var (age, name) = printNameAndAge();  // Now no longer need to use getter methods
  print(age);

  print('Name: ${name.$2}, Age: ${name.$1}');  // name.$1 is the first value of the tuple, name.$2 is the second value of the tuple
  
  print(name.$1); // Direct method to access values of the tuple

  // .$1, .$2 are the tuple's getter properties, which are used to access the values of the tuple. The first value is accessed using .$1 and the second value is accessed using .$2

  String name;
  printNameAgeGreetings(name: 'Krishna', age: 20, greeting: 'Hello');

  printStuff();

}