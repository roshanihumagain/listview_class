import 'package:listview_class/view/student_output_view.dart';
import 'package:material_ui/material_ui.dart';
import 'package:listview_class/view/student_details_view.dart';
 
void main(){
  runApp(
    MaterialApp(
   initialRoute: '/',
   routes: {
    '/':(context)=> const StudentDetailsView(),
    '/output':(context)=> const StudentOutputView(),
 
   },
  ));
}