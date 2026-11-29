// Map => key: value pair
//unique keys

void main(){
  List<int> list = [10,15,30];

  Map<String, int> marks = {
    'Krishna': 10,
    'Dhatri': 15,
    'Sara': 30,
  };

  print(marks);

  print(marks['Sonal']?.isEven);
  if(marks['Sonal'] == null)
    print('Sonal does not Exist!!');
  else
    print(marks['Sonal']!.isEven);

  // Adding to a map
  marks['Vikas'] = 50;
  print(marks);

  marks.addAll({
    'Sneha': 12,
    'Yatharth': 50,
  });
  print(marks);



  // Removing
  marks.remove('Sneha');
  print(marks);



  // Iterating
  for(int i=0;i<marks.length;i++){
    print(marks.keys.toList()[i]);       // print the keys present in the map.
    print('${marks.keys.toList()[i]}: ${marks.values.toList()[i]}');  // print the key: value pairs
  }

  //for-each
  marks.forEach((key, value){
    print('$key: $value');
  });

  //--------------------------------------------------------------------------------------------------------------------------------

  //List of Maps
  Map<String, int> Krishna = {
    'English': 20,
    'Maths': 20,
    'CS': 20,
  };

  List<Map<String, int>> studentMarks = [
    {
    'English': 20,
    'Maths': 20,
    'CS': 15,
    },
  {
    'English': 10,
    'Maths': 0,
    'CS': 5,
    },
    Krishna,
  ];

  studentMarks.map((e){        // marks.map returns an iterable, which has lazy loading
    print(e);
  }).toList();                                      //  converted to list to remove this iterable and lazy loading
  // prints the set form.


  studentMarks.map((e){        // prints separate separate values for all
    e.forEach((key, value){
      print('$key : $value');
    });
  }).toList();

}