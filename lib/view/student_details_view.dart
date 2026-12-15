import 'package:listview_class/core/common/student_listview.dart';
import 'package:listview_class/module/student.dart';
import 'package:material_ui/material_ui.dart';
 
class StudentDetailsView extends StatefulWidget {
  const new({super.key});
 
  @override
  State<StudentDetailsView> createState() => _StudentDetailsViewState();
}
 
class _StudentDetailsViewState extends State<StudentDetailsView> {
  final _gap =const SizedBox(
            height: 8
          );
  final items =[
   const DropdownMenuItem(value: 'Kathmandu',child: Text('Kathmandu')),
   const DropdownMenuItem(value :'Pokhara',child: Text('Pokhara')),
   const DropdownMenuItem(value: 'Chitwan',child: Text('Chitwan')),
  ];
  List <Student> lstStudents = [];
  String? selectedcity;
 
  //Controller
  final _fnameController = TextEditingController();
  final _lnameController = TextEditingController();
 
 
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Detail'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all( 10),
        child: Column(
        children: [
          TextFormField(
            controller: _fnameController,
            decoration: InputDecoration(
              labelText: 'Enter fname',
              border: OutlineInputBorder(),
            ),
          ),
          _gap,
          TextFormField(
            controller: _lnameController,
             decoration: InputDecoration(
              labelText: 'Enter lname',
              border: OutlineInputBorder(),
            ),
          ),
          _gap,
          DropdownButtonFormField(
            // icon: Icon(Icons.arrow_downward),
            items: items, onChanged: (value){
              setState(() {
              selectedcity= value;
            });
            },
            decoration: const InputDecoration(
            labelText: 'Select city',
            border: OutlineInputBorder(),
          ),),
          _gap,
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                Student student =
                 Student(fname: _fnameController.text.trim(),
                 lname: _lnameController.text.trim(),
                 city: selectedcity!,
                 );
                 setState(() {
                   lstStudents.add(student);
                 });
                 
              },
              child: const Text('Add Student'),
            ),
 
          ),
           _gap,
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/output',
                 arguments: lstStudents,
                 );
              },
              child: const Text('View Students'),
            ),
 
          ),
          //Display student details in listview
          lstStudents.isEmpty
           ? const Text('No data')
           :StudentListView(lstStudents:lstStudents)
         
         
        ],
      ),
      ),
    );
   
  }
  @override
  void dispose(){
    _fnameController.dispose();
    _lnameController.dispose();
    super.dispose();
  }
}
 