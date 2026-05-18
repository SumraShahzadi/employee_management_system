class Employee {
  int? id;
  String name;
  String designation;
  String salary;

  Employee({
    this.id,
    required this.name,
    required this.designation,
    required this.salary,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'designation': designation,
      'salary': salary,
    };
  }

  factory Employee.fromMap(Map<String, dynamic> map) {
    return Employee(
      id: map['id'],
      name: map['name'],
      designation: map['designation'],
      salary: map['salary'],
    );
  }
}