import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:habit_tracker_app/habitsclass.dart';
import 'package:habit_tracker_app/providers/habitsprovider.dart';
import 'package:provider/provider.dart';

class Addhabitsscreen extends StatefulWidget {
  const Addhabitsscreen({super.key});

  @override
  State<Addhabitsscreen> createState() => _Addhabitsscreen();
}

class _Addhabitsscreen extends State<Addhabitsscreen> {
   final _formKey=GlobalKey<FormState>();

  TextEditingController _habitname=TextEditingController();
  TextEditingController _description=TextEditingController();
  @override
  Widget build(BuildContext context) {
final provider=Provider.of<Habitsprovider>(context,listen: false);
    return Scaffold(
      appBar: AppBar(
        title: Text('Add Habits',style: TextStyle(fontSize: 25.0,fontWeight: FontWeight.w600)),
      ),
      body:Form(
        key: _formKey,
        child: 
      Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextFormField(
              controller: _habitname,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'enter habitname',
              ),
              validator: (value) => value!.isEmpty?'enter habit name':null,
              ),
              SizedBox(height: 20),
              TextFormField(
                controller: _description,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: 'enter decription',
                ),
                validator: (value) => value!.isEmpty?'enter description':null,
              ),
              SizedBox(height:30),
              ElevatedButton(
                onPressed: (){
                  if(_formKey.currentState!.validate()){
                    final habit=Habitscalss(
                      habitname: _habitname.text, 
                      description: _description.text,
                      is_done:false,
                      );
                      provider.addhabits(habit);
                      Navigator.pop(context);
                  }
                
                },
              
                child: Text('Add Habits'), 
                ),
          ],
        ),
        ),
      ),
    );
  }
}