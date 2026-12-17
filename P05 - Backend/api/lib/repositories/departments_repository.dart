import 'package:postgres/postgres.dart';

import '../database/postgres/postgres_database.dart';
import '../models/department.dart';

class DepartmentsRepository {
  final PostgresDatabase _database;

  DepartmentsRepository(this._database);

  // Obtener todos los departamentos.
  Future<List<Department>> findAll() async {
    final result = await _database.pool.execute('''
      SELECT deptno, name, location
      FROM public.departments
      ORDER BY deptno
      ''');

    return [
      for (final row in result)
        Department.fromMap(row.toColumnMap())
    ];
  }

  // Buscar un departamento por identificador.
  Future<Department?> findById(int deptNo) async {
    final result = await _database.pool.execute(
      Sql.named('''
        SELECT deptno, name, location
        FROM public.departments
        WHERE deptno = @deptNo
        '''),
      parameters: {'deptNo': deptNo},
    );

    if (result.isEmpty) {
      return null;
    }

    return Department.fromMap(result.first.toColumnMap());
  }

  // Crear un departamento.
  Future<Department> create({
    required int deptNo,
    required String name,
    required String location,
  }) async {
    final result = await _database.pool.execute(
      Sql.named('''
        INSERT INTO public.departments (deptno, name, location)
        VALUES (@deptNo, @name, @location)
        RETURNING deptno, name, location
        '''),
      parameters: {
        'deptNo': deptNo,
        'name': name,
        'location': location,
      },
    );

    return Department.fromMap(result.first.toColumnMap());
  }

  // Actualizar un departamento.
  Future<Department?> update({
    required int deptNo,
    required String name,
    required String location,
  }) async {
    final result = await _database.pool.execute(
      Sql.named('''
        UPDATE public.departments
        SET name = @name,
            location = @location
        WHERE deptno = @deptNo
        RETURNING deptno, name, location
        '''),
      parameters: {
        'deptNo': deptNo,
        'name': name,
        'location': location,
      },
    );

    if (result.isEmpty) {
      return null;
    }

    return Department.fromMap(result.first.toColumnMap());
  }
}