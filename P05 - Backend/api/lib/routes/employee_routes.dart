import 'dart:io';
import 'dart:convert';

import 'package:postgres/postgres.dart';
import 'package:shelf/shelf.dart';
import 'package:shelf_router/shelf_router.dart';

import '../services/employees_service.dart';
import '../utils/json_response.dart';

// ===================================
// REGISTRO DE RUTAS
// ===================================

void registerEmployeeRoutes(
  Router router,
  EmployeesService service,
) {

  // ---------------------------------
  // GET /api/employees
  // Obtener todos los empleados.
  // ---------------------------------

  router.get('/api/employees', (Request request) async {
    try {
      final employees = await service.getAllEmployees();

      return jsonResponse({
        'total': employees.length,
        'data': employees.map((employee) => employee.toJson()).toList(),
      });

    } catch (error) {
      return _handleError(error);
    }
  });


  // ---------------------------------
  // GET /api/employees/:id
  // Obtener un empleado por ID.
  // ---------------------------------

  router.get('/api/employees/<id>', (
    Request request,
    String id,
  ) async {
    final employeeId = int.tryParse(id);

    if (employeeId == null) {
      return jsonResponse(
        {'error': 'El identificador no es válido.'},
        statusCode: 400,
      );
    }

    try {
      final employee = await service.getEmployeeById(employeeId);

      if (employee == null) {
        return jsonResponse(
          {'error': 'Empleado no encontrado.'},
          statusCode: 404,
        );
      }

      return jsonResponse({
        'data': employee.toJson(),
      });

    } on ArgumentError catch (error) {
      return jsonResponse(
        {'error': error.message.toString()},
        statusCode: 400,
      );

    } catch (error) {
      return _handleError(error);
    }
  });


  // ---------------------------------
  // POST /api/employees
  // Crear un empleado.
  // ---------------------------------

  router.post('/api/employees', (Request request) async {
    final parsed = await _readJsonBody(request);

    if (parsed.errorResponse != null) {
      return parsed.errorResponse!;
    }

    final body = parsed.data!;

    final name = body['name'];
    final surname1 = body['surname1'];
    final surname2 = body['surname2'];
    final phone = body['phone'];
    final job = body['job'];
    final email = body['email'];
    final deptNo = body['deptNo'];

    if (name is! String ||
        surname1 is! String ||
        surname2 is! String ||
        phone is! String ||
        job is! String ||
        email is! String ||
        (deptNo != null && deptNo is! int)) {
      return jsonResponse(
        {
          'error': 'Los campos name, surname1, surname2, phone, job y email son obligatorios. deptNo debe ser un entero o null.',
        },
        statusCode: 400,
      );
    }

    try {
      final employee = await service.createEmployee(
        name: name,
        surname1: surname1,
        surname2: surname2,
        phone: phone,
        job: job,
        email: email,
        deptNo: deptNo as int?,
      );

      return jsonResponse(
        {'data': employee.toJson()},
        statusCode: 201,
        headers: {
          'location': '/api/employees/${employee.id}',
        },
      );

    } on ArgumentError catch (error) {
      return jsonResponse(
        {'error': error.message.toString()},
        statusCode: 400,
      );

    } catch (error) {
      return _handleError(error);
    }
  });


  // ---------------------------------
  // PUT /api/employees/:id
  // Actualizar un empleado.
  // ---------------------------------

  router.put('/api/employees/<id>', (
    Request request,
    String id,
  ) async {
    final employeeId = int.tryParse(id);

    if (employeeId == null) {
      return jsonResponse(
        {'error': 'El identificador no es válido.'},
        statusCode: 400,
      );
    }

    final parsed = await _readJsonBody(request);

    if (parsed.errorResponse != null) {
      return parsed.errorResponse!;
    }

    final body = parsed.data!;

    final name = body['name'];
    final surname1 = body['surname1'];
    final surname2 = body['surname2'];
    final phone = body['phone'];
    final job = body['job'];
    final email = body['email'];
    final deptNo = body['deptNo'];

    if (name is! String ||
        surname1 is! String ||
        surname2 is! String ||
        phone is! String ||
        job is! String ||
        email is! String ||
        (deptNo != null && deptNo is! int)) {
      return jsonResponse(
        {
          'error': 'Los campos name, surname1, surname2, phone, job y email son obligatorios. deptNo debe ser un entero o null.',
        },
        statusCode: 400,
      );
    }

    try {
      final employee = await service.updateEmployee(
        id: employeeId,
        name: name,
        surname1: surname1,
        surname2: surname2,
        phone: phone,
        job: job,
        email: email,
        deptNo: deptNo as int?,
      );

      if (employee == null) {
        return jsonResponse(
          {'error': 'Empleado no encontrado.'},
          statusCode: 404,
        );
      }

      return jsonResponse({
        'data': employee.toJson(),
      });

    } on ArgumentError catch (error) {
      return jsonResponse(
        {'error': error.message.toString()},
        statusCode: 400,
      );

    } catch (error) {
      return _handleError(error);
    }
  });
}


// ===================================
// VALIDACIÓN DEL CUERPO JSON
// ===================================

class _JsonBodyResult {
  final Map<String, dynamic>? data;
  final Response? errorResponse;

  const _JsonBodyResult.success(this.data)
      : errorResponse = null;

  const _JsonBodyResult.failure(this.errorResponse)
      : data = null;
}

Future<_JsonBodyResult> _readJsonBody(
  Request request,
) async {

  // Comprobar Content-Type.
  final contentType = request.headers['content-type'] ?? '';

  if (!contentType.toLowerCase().contains('application/json')) {
    return _JsonBodyResult.failure(
      jsonResponse(
        {'error': 'Se requiere Content-Type application/json.'},
        statusCode: 415,
      ),
    );
  }

  // Decodificar JSON.
  dynamic decoded;

  try {
    decoded = jsonDecode(await request.readAsString());

  } on FormatException {
    return _JsonBodyResult.failure(
      jsonResponse(
        {'error': 'El cuerpo no contiene JSON válido.'},
        statusCode: 400,
      ),
    );
  }

  // Comprobar que sea un objeto JSON.
  if (decoded is! Map<String, dynamic>) {
    return _JsonBodyResult.failure(
      jsonResponse(
        {'error': 'Se esperaba un objeto JSON.'},
        statusCode: 400,
      ),
    );
  }

  return _JsonBodyResult.success(decoded);
}


// ===================================
// GESTIÓN DE ERRORES
// ===================================

Response _handleError(Object error) {
  stderr.writeln('Error en EmployeesRepository/EmployeesService: $error');

  // Clave primaria o email duplicado.
  if (error is ServerException && error.code == '23505') {
    return jsonResponse(
      {'error': 'Ya existe un empleado con esos datos únicos.'},
      statusCode: 409,
    );
  }

  // Violación de clave foránea.
  if (error is ServerException && error.code == '23503') {
    return jsonResponse(
      {'error': 'El departamento indicado no existe.'},
      statusCode: 400,
    );
  }

  // Error interno.
  return jsonResponse(
    {'error': 'Error interno del servidor.'},
    statusCode: 500,
  );
}