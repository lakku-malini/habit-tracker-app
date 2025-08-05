import 'package:flutter/material.dart';
import 'package:habit_tracker_app/providers/userprovider.dart';
import 'package:habit_tracker_app/screens/habitsscreen.dart';
import 'package:provider/provider.dart';

class Loginpage extends StatefulWidget {
  const Loginpage({super.key});

  @override
  State<Loginpage> createState() => _LoginpageState();
}

class _LoginpageState extends State<Loginpage> {
final _formKey=GlobalKey<FormState>();
TextEditingController _username  =TextEditingController();
  TextEditingController _password =TextEditingController();
  @override
  Widget build(BuildContext context) {
    final provider=Provider.of<Userprovider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text('login Page',style: TextStyle(fontSize: 25.0,fontWeight: FontWeight.w500),
        ),
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
      ),
      body:Form(
        key:_formKey,
        child:  Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            
          children: [
            Text('Username',style: TextStyle(fontSize:14.0,fontWeight: FontWeight.w400),
            ),
           TextFormField(
            controller: _username,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              hintText: ' enter Username',
            ),
            validator:  (value) => value!.isEmpty?'enter username':null,
           ),
           SizedBox(height: 20),
           Text('Paasword',style:TextStyle(fontSize:14.0,fontWeight: FontWeight.w400)),
           TextFormField(
            controller: _password,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              hintText: 'enter password',
            ),
            validator: (value) => value!.isEmpty?'enter password':null,
           ),
           SizedBox(height:40),
           ElevatedButton(
            onPressed: () async {
  if (_formKey.currentState!.validate()) {
    await provider.login(_username.text, _password.text);

    if (provider.userlist != null) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => Habitsscreen()),
      );
    } else if (provider.error != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(provider.error!)),
      );
    }
  }
},
 child: Text("Login"),
           )
          ],
                ),
        ),
      )
      );
  }
}