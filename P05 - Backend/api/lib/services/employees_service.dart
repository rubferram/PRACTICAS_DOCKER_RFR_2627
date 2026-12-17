
import '../models/employee.dart';
import '../repositories/employees_repository.dart';

class EmployeesService {
  final EmployeesRepository _repository;

  EmployeesService(this._repository);

  // Obtener todos los empleados.
  Future<List<Employee>> getAllEmployees() {
    return _repository.findAll();
  }

  // Obtener un empleado por identificador.
  Future<Employee?> getEmployeeById(int id) {
    _validateId(id);
    return _repository.findById(id);
  }

  // Crear un empleado.
  Future<Employee> createEmployee({
    required String name,
    required String surname1,
    required String surname2,
    required String phone,
    required String job,
    required String email,
    int? deptNo,
  }) async {
    final cleanName = _validateName(name);
    final cleanSurname1 = _validateSurname1(surname1);
    final cleanSurname2 = _validateSurname2(surname2);
    final cleanPhone = _validatePhone(phone);
    final cleanJob = _validateJob(job);
    final cleanEmail = _validateEmail(email);

    if (deptNo != null) {
      _validateDepartmentId(deptNo);
    }

    return _repository.create(
      name: cleanName,
      surname1: cleanSurname1,
      surname2: cleanSurname2,
      phone: cleanPhone,
      job: cleanJob,
      email: cleanEmail,
      deptNo: deptNo,
    );
  }

  // Actualizar un empleado.
  Future<Employee?> updateEmployee({
    required int id,
    required String name,
    required String surname1,
    required String surname2,
    required String phone,
    required String job,
    required String email,
    int? deptNo,
  }) async {
    _validateId(id);

    final cleanName = _validateName(name);
    final cleanSurname1 = _validateSurname1(surname1);
    final cleanSurname2 = _validateSurname2(surname2);
    final cleanPhone = _validatePhone(phone);
    final cleanJob = _validateJob(job);
    final cleanEmail = _validateEmail(email);

    if (deptNo != null) {
      _validateDepartmentId(deptNo);
    }

    return _repository.update(
      id: id,
      name: cleanName,
      surname1: cleanSurname1,
      surname2: cleanSurname2,
      phone: cleanPhone,
      job: cleanJob,
      email: cleanEmail,
      deptNo: deptNo,
    );
  }

  // Validar el identificador.
  void _validateId(int id) {
    if (id <= 0) {
      throw ArgumentError(
        'El identificador debe ser un número positivo.',
      );
    }
  }

  // Validar el identificador del departamento.
  void _validateDepartmentId(int deptNo) {
    if (deptNo <= 0) {
      throw ArgumentError(
        'El identificador del departamento debe ser positivo.',
      );
    }
  }

  // Validar y normalizar el nombre.
  String _validateName(String name) {
    final cleanName = name.trim();

    if (cleanName.isEmpty) {
      throw ArgumentError('El nombre es obligatorio.');
    }

    if (cleanName.length > 50) {
      throw ArgumentError(
        'El nombre no puede superar los 50 caracteres.',
      );
    }

    return cleanName;
  }

  // Validar y normalizar el primer apellido.
  String _validateSurname1(String surname) {
    final cleanSurname = surname.trim();

    if (cleanSurname.isEmpty) {
      throw ArgumentError('El primer apellido es obligatorio.');
    }

    if (cleanSurname.length > 50) {
      throw ArgumentError(
        'El primer apellido no puede superar los 50 caracteres.',
      );
    }

    return cleanSurname;
  }

  // Validar y normalizar el segundo apellido.
  String _validateSurname2(String surname) {
    final cleanSurname = surname.trim();

    if (cleanSurname.isEmpty) {
      throw ArgumentError('El segundo apellido es obligatorio.');
    }

    if (cleanSurname.length > 50) {
      throw ArgumentError(
        'El segundo apellido no puede superar los 50 caracteres.',
      );
    }

    return cleanSurname;
  }

  // Validar y normalizar el teléfono.
  String _validatePhone(String phone) {
    final cleanPhone = phone.trim();

    if (cleanPhone.isEmpty) {
      throw ArgumentError('El teléfono es obligatorio.');
    }

    if (cleanPhone.length > 20) {
      throw ArgumentError(
        'El teléfono no puede superar los 20 caracteres.',
      );
    }

    return cleanPhone;
  }

  // Validar y normalizar el puesto de trabajo.
  String _validateJob(String job) {
    final cleanJob = job.trim();

    if (cleanJob.isEmpty) {
      throw ArgumentError('El puesto de trabajo es obligatorio.');
    }

    if (cleanJob.length > 50) {
      throw ArgumentError(
        'El puesto de trabajo no puede superar los 50 caracteres.',
      );
    }

    return cleanJob;
  }

  // Validar y normalizar el correo electrónico.
  String _validateEmail(String email) {
    final cleanEmail = email.trim().toLowerCase();

    if (cleanEmail.isEmpty) {
      throw ArgumentError('El correo es obligatorio.');
    }

    if (cleanEmail.length > 100) {
      throw ArgumentError(
        'El correo no puede superar los 100 caracteres.',
      );
    }

    final emailPattern = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

    if (!emailPattern.hasMatch(cleanEmail)) {
      throw ArgumentError('El correo electrónico no es válido.');
    }

    return cleanEmail;
  }
}
