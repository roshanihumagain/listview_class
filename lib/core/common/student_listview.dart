import 'package:listview_class/module/student.dart';
import 'package:material_ui/material_ui.dart';
 

class StudentListView extends StatelessWidget {
  const StudentListView({
    super.key,
    required this.lstStudents,
    });
    final List<Student>lstStudents;
 
  @override
  Widget build(BuildContext context) {
    return Expanded(
            child: ListView.separated(
              separatorBuilder: (context , index){
                return const Divider(
                  thickness: 10,
                );
              },
              itemCount: lstStudents.length,
              itemBuilder: (context,index){
                return  ListTile(
                  leading: Icon(Icons.abc_outlined),
                  title: Text(
                     '${lstStudents[index].fname} ${lstStudents[index].lname}',
                  ),
                 subtitle: Text(lstStudents[index].city),
                 trailing:  IconButton(onPressed: () {},
                  icon: const Icon(Icons.delete)),
 
                );
              },
            ),
          );
  }
}
 