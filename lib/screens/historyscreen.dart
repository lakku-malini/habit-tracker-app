import 'package:flutter/material.dart';
import 'package:habit_tracker_app/providers/habitsprovider.dart';
import 'package:provider/provider.dart';

class Historyscreen extends StatefulWidget {
  const Historyscreen({super.key});

  @override
  State<Historyscreen> createState() => _HistoryscreenState();
}

class _HistoryscreenState extends State<Historyscreen> {
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Histoty',style:TextStyle(fontSize: 20,fontWeight: FontWeight.bold)),centerTitle: true,
        backgroundColor:Theme.of(context).appBarTheme.backgroundColor ,
      ),
      body:Consumer<Habitsprovider>(
        builder: (context, value, child) {
          final history=value.habithistory;
         if(history.isEmpty) {
           return Center(child:Text("NO History"));
          } 
          return  ListView.builder(
            itemCount: history.length,
            itemBuilder: (context, index) {
              final habit= history[index];
              final date=habit["date"];
              final completed= (habit["completed"] is List) ? List<String>.from(habit["completed"]): <String>[];
              return ListTile(
                title:Text('Date:$date',style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold,color:Colors.black)),
                subtitle: Text('compled:${completed.join(',')}'),
              );
            },);
        },)
    );
  }
}