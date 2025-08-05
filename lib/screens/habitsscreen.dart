import 'package:flutter/material.dart';
import 'package:habit_tracker_app/providers/habitsprovider.dart';
import 'package:habit_tracker_app/providers/userprovider.dart';
import 'package:habit_tracker_app/screens/addhabitsscreen.dart';
import 'package:habit_tracker_app/screens/historyscreen.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';


class Habitsscreen extends StatefulWidget {
  const Habitsscreen({super.key});

  @override
  State<Habitsscreen> createState() => _HabitsscreenState();
}

class _HabitsscreenState extends State<Habitsscreen> {
  @override
  @override
  Widget build(BuildContext context) {
    final provider1=Provider.of<Userprovider>(context,listen: false);
    return Scaffold(
      appBar: AppBar(
        title: Text('Habits ',style: TextStyle(fontSize: 25.0,fontWeight: FontWeight.w700),
        ),
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
        actions: [
          IconButton(
            onPressed: (){
              Navigator.push(context, MaterialPageRoute(builder: (context)=>Historyscreen()));
            },
             icon: Text('History')),
          Tooltip(
            message: 'Logout',textStyle: TextStyle(fontWeight: FontWeight.bold),
            child:IconButton(
              onPressed: (){
              provider1.logout();
              Navigator.pop(context);
              }, 
               icon: Icon(Icons.logout)),
            ),
            ],
      ),
      body: Padding(padding: EdgeInsets.all(16.0),
      child: Column(
        children: [
          Expanded(
            child: Consumer<Habitsprovider>(
              builder:(context, value, child) {
                final habits=value.habits;
                return ListView.builder(
                  itemCount: habits.length,
                  itemBuilder: (context, index) {
                    return Card( 
                       color: habits[index].is_done? Colors.yellow: Colors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(16)),
                      child: ListTile(
                      leading: Checkbox(value: habits[index].is_done, 
                      onChanged: (newvalue){
                        value.togglehabit(index);
                        
                      }
                      ),
                      title: Text(habits[index].habitname,style: TextStyle(fontSize: 18.0,fontWeight: FontWeight.bold,color: Colors.pink),
                      ),
                      subtitle: Column(
                        
                        children: [
                          Text(habits[index].description,style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold,color: Colors.black38)),
                            SizedBox(height: 4),
                             Text("Added on: ${DateFormat('dd-MM-yyyy').format(habits[index].date)}",style: TextStyle(fontSize: 14, color: Colors.grey[600])),

                          
                        ],
                      ),
                      trailing: IconButton(
                        onPressed: (){
                        value.removehabit(index);
                        }, icon:Icon(Icons.delete)),
                      ),
                    );
                  },);
              }, )
            ),
        ],
      ),
      ),

  floatingActionButton: FloatingActionButton(
    onPressed: () {
      Navigator.push(context, MaterialPageRoute(builder: (context)=>Addhabitsscreen()));
    },
    child: Icon(Icons.add),
  ),

  floatingActionButtonLocation: FloatingActionButtonLocation.endFloat, 
);

  }
}