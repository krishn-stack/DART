// Exception Handling: only can handle runtime or logical


void main(){
    print(10~/3);                             // 10/3 = 3.3333, so only integer is returned
    print(10/0);

    try{
      print(10~/0);
    }
    on ArgumentError catch(e){                  // used to catch some kind of exceptions either user-defined or in-built
      print('Hello');
    }
    catch (e){                               // e-> exception
      print("Error occured");
    }
    finally{                                 // always executed
      print('finally executed');
    }
    print('Krishna');
}