import 'package:http/http.dart' as http;
import 'dart:convert';

void main() async{

  var url = Uri.https('jsonplaceholder.typicode.com', 'users/1');

  try{
    final result = await http.get(url);
    print(jsonDecode(result.body)['name']);
  }
  catch(e){
    print(e.runtimeType);
    print("Some Unexpected Error occured!!");
  }


}

