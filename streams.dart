/*Streams: An Asynchronous generator which allows us to produce a sequence of values over time
  It always listens to the user's input and listens if user change their name.
  A request to subscribe i.e. just keep giving me updates abt user's actions.
  */

/* async* => Stream
   async => Future
*/

// Stream<int> countDown() async* {      //Stream shouldn't be void, it always need to return smtg
//   for(int i=5;i>0;i--) {
//     yield i;                          // In Stream you cannot return(because of async*), you need to yield
//     await Future.delayed(Duration(seconds: 1));
//   }
// }


import 'dart:async';

// Stream<int> countDown() {              // Here, we return because async* not used
//
//   return Stream.periodic(Duration(seconds: 1), (val){
//     return (val);
//   });
// }

void countDown(){

  StreamController controller = new StreamController<int>();

  controller.sink.add(1);
  controller.sink.add(2);
  controller.sink.add(3);
  controller.sink.add(4);
  controller.sink.add(5);
  controller.sink.add(6);
  controller.sink.addError('Hello Krishnaa!!');
  controller.sink.close();

  controller.stream.listen((val){
    print(val);
  }, onError: (err){
    print(err);
  });

  controller.close();          // Good practice to close the controller as well as sink after tasks are completed
}

void main() async{

  // print(countDown().first);          // Instance of 'Future<int>'
  // print(await countDown().first);    // Prints only the first value

  /* .listen() gives a stream subscription, a listener on stream and can save a reference to the streams subscription.
    This allows us to pause, resume or cancel the flow of data they receive.
   */

  // await countDown().listen((val) {
  //   print(val);
  // });

  // No await
  // countDown().listen((val) {
  //   print(val);
  // }, onDone: () {
  //   print("Finished!!!");
  // });

  countDown();
  print("krisna");
}