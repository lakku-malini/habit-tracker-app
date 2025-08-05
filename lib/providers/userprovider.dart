import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:habit_tracker_app/sharedprefhelper.dart';
import 'package:http/http.dart' as http;


class Userclass {
  String username;
  String accessToken;
  Userclass({
    required this.username,
    required this.accessToken,
  });
   factory Userclass.fromJson(Map<String,dynamic> json)=>Userclass(username: json["username"]??"", accessToken: json["accessToken"]??"");
   Map<String,dynamic> toJson()=>{"username":username,"accessToken":accessToken};
   }
class Userprovider  extends ChangeNotifier{
  late String? _error;
  Userclass? userlist;
  bool isloading=true;
  String? get error=>_error;
  Future<void> login(String username,String password)async{
    isloading=true;
    _error=null;
    notifyListeners();
    try{
    final uri=Uri.parse('https://dummyjson.com/auth/login');
    final response= await http.post(uri,headers: {
      'Content-Type': 'application/json'},
      body:jsonEncode({"username":username,"password":password}));
      print("response:${response.statusCode}");
      print("${response.reasonPhrase}");
  if(response.statusCode==200){
    final  data=jsonDecode(response.body);
    userlist= Userclass.fromJson(data);
    await SharedPrefHelper.setString("accessToken",data['accessToken']);
    await SharedPrefHelper.setString("username",data['username']);
     await SharedPrefHelper.setBool("isLoggedIn", true); 
    print(" saved user details :$userlist");
  }
  else
  {
  _error = 'login failed${response.statusCode}';
  }
  }catch(e){
    _error=e.toString();
  }
  isloading=false;
  notifyListeners();

   }
   Future<void> logout() async{
     userlist=null;
     
     await SharedPrefHelper.remove("accessToken");
     await SharedPrefHelper.remove("username");
     await SharedPrefHelper.setBool("isLoggedIn", false);
     notifyListeners();
   }
   Future<void> logincheck() async{
    final accessToken = await SharedPrefHelper.getString('accessToken');
    final username= await SharedPrefHelper.getString('username');
    
  
    if(accessToken!=null&&username!=null){
      userlist=Userclass(username: username, accessToken: accessToken);
      await SharedPrefHelper.setBool("isLoggedIn", true);
    }else{
     userlist=null;
     await SharedPrefHelper.setBool("isLoggedIn", false); 
    }
     print("$userlist");
    notifyListeners();
   }
  

}