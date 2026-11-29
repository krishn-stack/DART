// List:  ordered collection of objects

class Student{
  String? name;
  double? marks;
  Student(String name, double marks) {
    this.name = name;
    this.marks = marks;
  }
  @override
  String toString(){
    return 'Student: $name, Marks: ${marks ?? 0}';
  }

}

/*class Student<T>{       // Here, <T> is to take any value in the initialization of constructor. class Student<T> can take any type of value in it constructor.
  T? name;
  Student(T name){
    this.name = name;
  }

  void setName(T name){
    print('New Name: $name');
  }
}*/


/*void main(){
  //Student student = new Student('10');   // or you can write: Student student = new Student<String>('10');   Both have same meaning


  List<double> list =  [10,20,30,40.3];    // <> called generics, restricts the type type of values a list can contain, w/o this list can have any type of values(i.e. String, int, double, bool etc.)
  print(list);
  print(list[2]);

  List<Student> studentList = [
    Student('Krishna', 10),
    Student('Rakesh', 20),
  ];

  print(studentList);                         // studentList[1] = Student('Dhatri', 85);  Doing this would update the current existing index
  studentList.add(Student('Dhatri', 30));     // Append to the List of same type as declared i.e. List<Student>
  studentList.insert(1, Student('Sara Simran', 40));    // studentList.insert(index at which to be inserted, data to be inserted);
  print(studentList);

  /*Filtering on basis  of marks
    1. An empty list of Students
    2. run for loop
    3. check if grade of any student is  greater than
    4. if true, add student to new empty list.
    5. print list outside loop
   */

  List<Student> filteredStudentList = [];

  for(int i=0;i<studentList.length;i++){
    if((studentList[i].marks?? 0) >= 20)
      filteredStudentList.add(studentList[i]);
  }

  /* 1. for-each types loop (for-in loop)
   for(Student student in studentList){
    if((student.marks?? 0) >= 20)
      filteredStudentList.add(student);
  }
  */

  /* 2. Iterable list approach
  Iterable<Student> filteredStudentList = [];
  filteredStudentList = studentList.where((student) => (student.marks??0) >= 20);
  print(filteredStudentList.toList());
  */

  print(filteredStudentList);

  print(studentList.reversed.toList());

}*/

//-------------------------------------------------------------------------------------------------------------------------------


// 2. Sets: unique elements present
void main(){
  Student Rakesh = new Student('Rakesh', 20);

  List<Student> studentList = [
    Student('Krishna', 10),
    Rakesh,
    Rakesh,
  ];

  print(studentList.toSet());

}
