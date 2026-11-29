/* Records are real values. Can store them in variables, pass them to and from functions and store them in lists. */

class Human {
  String Name;
  int age;

  Human(this.Name, this.age);
}

void main(){

  //var records = (4.5, 'hi', true, 2);
  var records = (4.5, greetings: 'Hi', isAdult: false, 2);
  print(records.greetings);
  print(records.$1);                  // $1, $2, $3, $4 all these are getters. Records are immutable and don't have setters.

  (double, int)? name = (4.5, 2);
  print(name);
  name = null;
  print(name);

  ({int x, int y, int z}) point = (x:1, y:2, z:3);
  ({int x, int y, int z}) color = (x:1, y:5, z:3);
  point = color;
  print(point);

  List<int> list = [1,2,3,5,6,7,4,6,3,7,2,5];
  // final [a,b,c,...] = list;
  // print('$a, $b, $c');

  final [a,b,c,...d] = list;      // if want to ignore any middle value, put _ in place of that
  print('$a, $b, $c, $d');

  Map<String, dynamic> jsoned = {
    'userId': 1,
    'id': 1,
    'title': 'sunt aut facere repellat provident',
    'body': 'quia et suscipit\nsuscript',
  };

  if(jsoned case {'userId': int userId, 'title': String title}){
    print(userId);
    print(title);
  }
  else{
    print('Incorrect JSON');
  }


  switch(jsoned){
    case {'userId': int userId, 'title': String title}:  print(userId); print(title);
    default: print("Incorrect JSON");
  }


  // Pattern matching in class
  final human = new Human('Krishna', 20);
  final Human(:Name, :age) = human;
  print(Name);
  print(age);
}