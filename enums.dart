// enum EmployeeType{
//   swe, finance, marketing
// }

enum EmployeeType{                       //enums are now used a classes
  swe(200000),
  finance(250000),
  marketing(150000);

  final double salary;
  const EmployeeType(this.salary);        // salary is getting fixed while compiling
}

class Employee{
  String name;
  EmployeeType type;

  Employee(this.name, this.type);

  void fn(){
    switch(type){
      case EmployeeType.swe: print('Software Engineering: ${type.salary}');
      case EmployeeType.finance: print('Finance: ${type.salary}');
      default: print('Marketing: ${type.salary}');
    }
  }

  void funcWithoutSwitch(){
    print('${type.name}: ${type.salary}');
  }
}


void main(){
  //Enums
  Employee emp1 = new Employee('Krishna Rastogi', EmployeeType.swe);
  Employee emp2 = new Employee('Dhatri RV', EmployeeType.finance);
  Employee emp3 = new Employee('Sonal', EmployeeType.marketing);

  emp1.fn();
  emp1.funcWithoutSwitch();

  emp2.fn();
  emp2.funcWithoutSwitch();

  emp3.fn();
  emp3.funcWithoutSwitch();

}