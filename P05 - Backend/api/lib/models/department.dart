class Department {
  final int deptNo;
  final String name;
  final String location;

  const Department({
    required this.deptNo,
    required this.name,
    required this.location,
  });

  // Construir un departamento a partir de un registro de PostgreSQL.
  factory Department.fromMap(Map<String, dynamic> map) {
    return Department(
      deptNo: (map['deptno'] as num).toInt(),
      name: map['name'] as String,
      location: map['location'] as String,
    );
  }

  // Convertir el departamento en un objeto JSON.
  Map<String, dynamic> toJson() {
    return {
      'deptNo': deptNo,
      'name': name,
      'location': location,
    };
  }
}