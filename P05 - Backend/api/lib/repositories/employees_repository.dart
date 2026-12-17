import 'package:postgres/postgres.dart';

import '../database/postgres/postgres_database.dart';
import '../models/employee.dart';

class EmployeesRepository {
  final PostgresDatabase _database;

  EmployeesRepository(this._database);

  // Obtener todos los empleados.
  Future<List<Employee>> findAll() async {
    final result = await _database.pool.execute('''
      SELECT employeeid, name, surname1, surname2,
             phone, job, email, deptno
      FROM public.employees
      ORDER BY employeeid
      ''');

    return [
      for (final row in result)
        Employee.fromMap(row.toColumnMap())
    ];
  }

  // Buscar un empleado por identificador.
  Future<Employee?> findById(int id) async {
    final result = await _database.pool.execute(
      Sql.named('''
        SELECT employeeid, name, surname1, surname2,
               phone, job, email, deptno
        FROM public.employees
        WHERE employeeid = @id
        '''),
      parameters: {'id': id},
    );

    if (result.isEmpty) {
      return null;
    }

    return Employee.fromMap(result.first.toColumnMap());
  }

  // Crear un empleado.
  Future<Employee> create({
    required String name,
    required String surname1,
    required String surname2,
    required String phone,
    required String job,
    required String email,
    int? deptNo,
  }) async {
    final result = await _database.pool.execute(
      Sql.named('''
        INSERT INTO public.employees
          (name, surname1, surname2, phone, job, email, deptno)
        VALUES
          (@name, @surname1, @surname2, @phone, @job, @email, @deptNo)
        RETURNING employeeid, name, surname1, surname2,
                  phone, job, email, deptno
        '''),
      parameters: {
        'name': name,
        'surname1': surname1,
        'surname2': surname2,
        'phone': phone,
        'job': job,
        'email': email,
        'deptNo': deptNo,
      },
    );

    return Employee.fromMap(result.first.toColumnMap());
  }

  // Actualizar un empleado.
  Future<Employee?> update({
    required int id,
    required String name,
    required String surname1,
    required String surname2,
    required String phone,
    required String job,
    required String email,
    int? deptNo,
  }) async {
    final result = await _database.pool.execute(
      Sql.named('''
        UPDATE public.employees
        SET name = @name,
            surname1 = @surname1,
            surname2 = @surname2,
            phone = @phone,
            job = @job,
            email = @email,
            deptno = @deptNo
        WHERE employeeid = @id
        RETURNING employeeid, name, surname1, surname2,
                  phone, job, email, deptno
        '''),
      parameters: {
        'id': id,
        'name': name,
        'surname1': surname1,
        'surname2': surname2,
        'phone': phone,
        'job': job,
        'email': email,
        'deptNo': deptNo,
      },
    );

    if (result.isEmpty) {
      return null;
    }

    return Employee.fromMap(result.first.toColumnMap());
  }
}