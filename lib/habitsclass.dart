class Habitscalss {
  String habitname;
  String description;
  bool is_done;
  DateTime date;
  Habitscalss({
    required this.habitname,
    required this.description,
     required this.is_done,
     DateTime? date,
  }) : date=date??DateTime.now();
  String tostorage()=>'$habitname|$description|$is_done|${date.toIso8601String()}';
  factory Habitscalss.fromstorage(String data){
    List<String> parts=data.split('|');
  if (parts.length < 4) {
    throw FormatException("Invalid data format: $data");
  }

  return Habitscalss(
    habitname: parts[0],
    description: parts[1],
    is_done: parts[2].toLowerCase() == 'true',
    date:DateTime.parse(parts[3]),
  );
  }

}