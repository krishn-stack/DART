/* Futures: a class that represents that a function or some computation may complete in the future and this will produce a result or an error.
  => Related to something known as asynchronous programing
  Asynchronous Programming: allows you to perform tasks concurrently without blocking the execution
*/

void main() async{

  print('Hey');
  print('Hello');
  print('Greeting!!');

  // These all print statements print after one another, i.e. w/o printing 'Hey', 'Hello' will not print and w/o 'Hello', 'Greetings!!' will not print.

  //Future<String> result = giveAResultAfter2Sec();     // returns 'Instance of 'Future<String>'

  /* await: Await pauses the current execution of the function having 'async' function, it waits for the time mentioned and after that time passed, the appropriate data is loaded into the result.
   In the meantime, the function is paused for, the other functions or UI or smtg outside that 'async' function keeps running without
   waiting for anything. Once the mentioned time has been elapsed then it starts the function from where it left and data is loaded into the
   variable.
   */

  String result = await giveAResultAfter2Sec();
  print(result);

  /*
  This makes execute all the synchronous statements run first, after that it waits for mentioned time and then is executed.
  No need to put async after main() and await to execute like this
  */
  giveAResultAfter2Sec().then((val){
    print(val);
  });

}

/* w/o async, function takes 2 sec to run, which means the user needs to wait for 2 sec, which spoils the user experience.
Functions having marked as 'async' must have a return type as 'Future'
*/
// Asynchronous function, it gonna take some time to execute and as soon as it executes 22 sec are over, result can be either an error or a proper String value.

Future<String> giveAResultAfter2Sec() async {
  //return 'Heyy!!!';
  return Future.delayed(Duration(seconds: 2), (){
    return 'Heyyy!!';
  });
}
