import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:habit_tracker_app/habitsclass.dart';
import 'package:habit_tracker_app/sharedprefhelper.dart';

class Habitsprovider  extends ChangeNotifier{
  List<Habitscalss> habits=[];
  List<Habitscalss> get _habits=>habits;
  final today=DateTime.now();
   List<Map<String,dynamic>> history=[];
   List<Map<String,dynamic>> get habithistory=>history;
  Future<void> init() async{
    
    await LoadHabits();
    await DailyReset();
    await loadHistoryFromPrefs();
  }
   Future<void> StoreHabits() async{
    List<String> listhabits= habits.map((list)=>list.tostorage()).toList();
    await SharedPrefHelper.setStringList("habits",listhabits);
    print('saved data ');
    notifyListeners();
   }
   Future<void> LoadHabits() async{
  
    List<String> storedhabits=await SharedPrefHelper.getStringList("habits")??[];
    print("Raw stored habits: $storedhabits");
    try {
    habits = storedhabits.map((str) => Habitscalss.fromstorage(str)).toList();
    print('Loaded habits: $habits');
  } catch (e) {
    print('Error loading habits: $e');
    habits = [];
  }

    notifyListeners();
    }
    void addhabits(Habitscalss habit){
      habits.add(habit);
      StoreHabits();
      notifyListeners();
    }
    void removehabit(index){
      habits.removeAt(index);
      StoreHabits();
      notifyListeners();

    }
    void togglehabit( int index){
      habits[index].is_done=!habits[index].is_done;
      StoreHabits();
      notifyListeners();
    }
     Future<void> SavedTodayHabitsToHistory() async{

      final formattedDate="${today.year}-${today.month.toString().padLeft(2,'0')}-${today.day.toString().padLeft(2,'0')}"; 
      final historyString=  await SharedPrefHelper.getString("habitHistory");
     if(historyString!=null&&historyString.isEmpty){
        final historylist=jsonDecode(historyString);
        history= List<Map<String,dynamic>>.from(historylist);
      }
      final completedHabits=habits.where((habits)=>habits.is_done).map((habits)=>habits.habitname).toList();
      // add habits to history
       history.add({"date":formattedDate,"completed":completedHabits});
       if(history.length>7){
       history=history.sublist( history.length-7);
       }
      await SharedPrefHelper.setString("habitHistory", jsonEncode(history));
      notifyListeners();
     }
     Future<void> DailyReset() async{
     final lastreset=  await SharedPrefHelper.getString("lastresetdate");
     if(lastreset!="${today.year}-${today.month}-${today.day}"){
        SavedTodayHabitsToHistory();
     }
     for(var habit in habits ){
      habit.is_done=false;
     }
     await StoreHabits();
     await SharedPrefHelper.setString("lastresetdate", "${today.year}-${today.month}-${today.day}");
     notifyListeners();
     }
     Future<void> loadHistoryFromPrefs() async {
  final historyString = await SharedPrefHelper.getString("habitHistory");
  if (historyString != null) {
    history = List<Map<String, dynamic>>.from(jsonDecode(historyString));
    notifyListeners();
  }
}

}
