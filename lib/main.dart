import 'package:flutter/material.dart';
import 'database/db_helper.dart';
import 'model/employee.dart';

void main() {
  runApp(EmployeeApp());
}

class EmployeeApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: EmployeeScreen(),
    );
  }
}

class EmployeeScreen extends StatefulWidget {
  @override
  _EmployeeScreenState createState() => _EmployeeScreenState();
}

class _EmployeeScreenState extends State<EmployeeScreen> {
  final db = DBHelper();

  final nameController = TextEditingController();
  final desigController = TextEditingController();
  final salaryController = TextEditingController();

  List<Employee> employees = [];

  @override
  void initState() {
    super.initState();
    loadEmployees();
  }

  loadEmployees() async {
    employees = await db.getEmployees();
    setState(() {});
  }

  clearFields() {
    nameController.clear();
    desigController.clear();
    salaryController.clear();
  }

  addEmployee() async {
    await db.insertEmployee(Employee(
      name: nameController.text,
      designation: desigController.text,
      salary: salaryController.text,
    ));
    clearFields();
    loadEmployees();
  }

  updateEmployee(Employee emp) async {
    await db.updateEmployee(Employee(
      id: emp.id,
      name: nameController.text,
      designation: desigController.text,
      salary: salaryController.text,
    ));
    clearFields();
    loadEmployees();
  }

  deleteEmployee(int id) async {
    await db.deleteEmployee(id);
    loadEmployees();
  }

  showForm({Employee? emp}) {
    if (emp != null) {
      nameController.text = emp.name;
      desigController.text = emp.designation;
      salaryController.text = emp.salary;
    }

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(emp == null ? "Add Employee" : "Update Employee"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: nameController, decoration: InputDecoration(labelText: "Name")),
            TextField(controller: desigController, decoration: InputDecoration(labelText: "Designation")),
            TextField(controller: salaryController, decoration: InputDecoration(labelText: "Salary")),
          ],
        ),
        actions: [
          ElevatedButton(
            child: Text(emp == null ? "Add" : "Update"),
            onPressed: () {
              emp == null ? addEmployee() : updateEmployee(emp);
              Navigator.pop(context);
            },
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Employee Management")),
      floatingActionButton: FloatingActionButton(
        onPressed: () => showForm(),
        child: Icon(Icons.add),
      ),
      body: ListView.builder(
        itemCount: employees.length,
        itemBuilder: (_, i) {
          final emp = employees[i];
          return ListTile(
            title: Text(emp.name),
            subtitle: Text("${emp.designation} | ${emp.salary}"),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: Icon(Icons.edit),
                  onPressed: () => showForm(emp: emp),
                ),
                IconButton(
                  icon: Icon(Icons.delete),
                  onPressed: () => deleteEmployee(emp.id!),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}