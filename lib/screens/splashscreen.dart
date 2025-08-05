import 'package:flutter/material.dart';
import 'package:habit_tracker_app/screens/habitsscreen.dart';
import 'package:habit_tracker_app/screens/loginpage.dart';
import 'package:habit_tracker_app/sharedprefhelper.dart';

class Splashscreen extends StatefulWidget {
  const Splashscreen({super.key});

  @override
  State<Splashscreen> createState() => _SplashscreenState();
}

class _SplashscreenState extends State<Splashscreen> {
  
  Future<void> _checkLoginStatus() async {
    await Future.delayed(const Duration(seconds: 5));
  final result =  await SharedPrefHelper.getBool('isLoggedIn') ;
final isLoggedIn =result ??false;
  if (isLoggedIn) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => Habitsscreen()),
    );
  } else {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => Loginpage()),
    );
  }
}
@override
  void initState() {
    // TODO: implement initState
    super.initState();
    _checkLoginStatus();
  }

   @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Welcome to HabbitApp'),
            SizedBox(height: 20),
            CircularProgressIndicator(),
          ],
        ),
      ),
    );
  }
}