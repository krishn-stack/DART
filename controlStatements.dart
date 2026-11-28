void main(){

  // if else_if else
  
  String value = 'Hi!!';

  int age = 20;
  switch(value){


    case 'Hi!!' when age > 20:  // used to add condition to a case in a switch statement, allowing for more complex matching logic. If condition doesn't match, that case won't execute.
      print('YEP!!!');
    // break; statements not needed in Dart.

    
    // If any cases are empty, there you need to use break; statement to avoid fall-through behavior, which is not allowed in Dart.
    case 'Hi!!':
    case 'Hello!!':
      print('Heloo!!!');
    
    
    default: 
      print('NOPE!!!');
  }

  
}