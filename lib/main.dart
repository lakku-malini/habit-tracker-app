import 'package:flutter/material.dart';
import 'package:habit_tracker_app/providers/habitsprovider.dart';
import 'package:habit_tracker_app/providers/userprovider.dart';
import 'package:habit_tracker_app/screens/splashscreen.dart';
import 'package:habit_tracker_app/sharedprefhelper.dart';
import 'package:provider/provider.dart';

void main() async {
   WidgetsFlutterBinding.ensureInitialized();
  await SharedPrefHelper.init();
  final habitProvider = Habitsprovider();
  await habitProvider.init(); 

runApp(
  MultiProvider(
    providers:[
      ChangeNotifierProvider(create: (_)=>Userprovider()),
       ChangeNotifierProvider.value(value: habitProvider),

    ],
    
    child: MyApp(),
  ),
);
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
    theme: ThemeData(
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.blue

      )
    ),
home:Splashscreen(),
      );
  
  }
}