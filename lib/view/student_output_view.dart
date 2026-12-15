import 'package:listview_class/core/common/student_listview.dart';
import 'package:listview_class/module/student.dart';
import 'package:material_ui/material_ui.dart';
 
class StudentOutputView extends StatefulWidget {
  const new({super.key});
 
  @override
  State<StudentOutputView> createState() => _StudentOutputViewState();
}
 
class _StudentOutputViewState extends State<StudentOutputView> {
  List<Student> lstStudents =[];
  @override
  void didChangeDependencies(){
    lstStudents = ModalRoute.of(context)!.settings.arguments as List<Student>;
    super.didChangeDependencies();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: lstStudents.isEmpty
      ?const Center(child: Text('Data chaina'))
      :StudentListView(lstStudents: lstStudents,),
    );
  }
}
 