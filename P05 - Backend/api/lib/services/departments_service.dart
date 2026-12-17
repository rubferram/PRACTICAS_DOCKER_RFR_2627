
import '../models/department.dart';
import '../repositories/departments_repository.dart';

class DepartmentsService {
  final DepartmentsRepository _repository;

  DepartmentsService(this._repository);

  // Obtener todos los departamentos.
  Future<List<Department>> getAllDepartments() {
    return _repository.findAll();
  }

  // Obtener un departamento por identificador.
  Future<Department?> getDepartmentById(int deptNo) {
    _validateId(deptNo);
    return _repository.findById(deptNo);
  }

  // Crear un departamento.
  Future<Department> createDepartment({
    required int deptNo,
    required String name,
    required String location,
  }) async {
    _validateId(deptNo);

    final cleanName = _validateName(name);
    final cleanLocation = _validateLocation(location);

    return _repository.create(
      deptNo: deptNo,
      name: cleanName,
      location: cleanLocation,
    );
  }

  // Actualizar un departamento.
  Future<Department?> updateDepartment({
    required int deptNo,
    required String name,
    required String location,
  }) async {
    _validateId(deptNo);

    final cleanName = _validateName(name);
    final cleanLocation = _validateLocation(location);

    return _repository.update(
      deptNo: deptNo,
      name: cleanName,
      location: cleanLocation,
    );
  }

  // Validar el identificador.
  void _validateId(int deptNo) {
    if (deptNo <= 0) {
      throw ArgumentError(
        'El identificador debe ser un número positivo.',
      );
    }
  }

  // Validar y normalizar el nombre.
  String _validateName(String name) {
    final cleanName = name.trim();

    if (cleanName.isEmpty) {
      throw ArgumentError('El nombre del departamento es obligatorio.');
    }

    if (cleanName.length > 50) {
      throw ArgumentError(
        'El nombre del departamento no puede superar los 50 caracteres.',
      );
    }

    return cleanName;
  }

  // Validar y normalizar la ubicación.
  String _validateLocation(String location) {
    final cleanLocation = location.trim();

    if (cleanLocation.isEmpty) {
      throw ArgumentError('La ubicación es obligatoria.');
    }

    if (cleanLocation.length > 100) {
      throw ArgumentError(
        'La ubicación no puede superar los 100 caracteres.',
      );
    }

    return cleanLocation;
  }
}
