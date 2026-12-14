void main() {
  String a = 'tahmid';
  String b = 'TAzowar';
  String c = 'Sachhya';
  String d = 'Best';

  dynamic e = a + b + c + d;

  //Simple concatination using +

  print(a + b + c + d);

  //conacatination using interpulation
  //interpulation symbol => $
  //Syntax : print("$variable_name$varibale_name$variable_Name");
  print("$a$b$c$d");

  //print using array of string
  print(e);
}
