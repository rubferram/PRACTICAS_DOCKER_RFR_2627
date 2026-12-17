class Employee {
  final int id;
  final String name;
  final String surname1;
  final String surname2;
  final String phone;
  final String job;
  final String email;
  final int? deptNo;

  const Employee({
    required this.id,
    required this.name,
    required this.surname1,
    required this.surname2,
    required this.phone,
    required this.job,
    required this.email,
    this.deptNo,
  });

  // Construir un empleado a partir de un registro de PostgreSQL.
  factory Employee.fromMap(Map<String, dynamic> map) {
    return Employee(
      id: (map['employeeid'] as num).toInt(),
      name: map['name'] as String,
      surname1: map['surname1'] as String,
      surname2: map['surname2'] as String,
      phone: map['phone'] as String,
      job: map['job'] as String,
      email: map['email'] as String,
      deptNo: (map['deptno'] as num?)?.toInt(),
    );
  }

  // Convertir el empleado en un objeto JSON.
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'surname1': surname1,
      'surname2': surname2,
      'phone': phone,
      'job': job,
      'email': email,
      'deptNo': deptNo,
    };
  }
}