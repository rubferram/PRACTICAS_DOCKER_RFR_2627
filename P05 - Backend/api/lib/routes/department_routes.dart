
import 'dart:convert';
import 'dart:io';

import 'package:postgres/postgres.dart';
import 'package:shelf/shelf.dart';
import 'package:shelf_router/shelf_router.dart';

import '../services/departments_service.dart';
import '../utils/json_response.dart';

// ===================================
// REGISTRO DE RUTAS
// ===================================

void registerDepartmentRoutes(
  Router router,
  DepartmentsService service,
) {

  // ---------------------------------
  // GET /api/departments
  // Obtener todos los departamentos.
  // ---------------------------------

  router.get('/api/departments', (Request request) async {
    try {
      final departments = await service.getAllDepartments();

      return jsonResponse({
        'total': departments.length,
        'data': departments.map((department) => department.toJson()).toList(),
      });

    } catch (error) {
      return _handleError(error);
    }
  });


  // ---------------------------------
  // GET /api/departments/:id
  // Obtener un departamento por ID.
  // ---------------------------------

  router.get('/api/departments/<id>', (
    Request request,
    String id,
  ) async {
    final deptNo = int.tryParse(id);

    if (deptNo == null) {
      return jsonResponse(
        {'error': 'El identificador no es válido.'},
        statusCode: 400,
      );
    }

    try {
      final department = await service.getDepartmentById(deptNo);

      if (department == null) {
        return jsonResponse(
          {'error': 'Departamento no encontrado.'},
          statusCode: 404,
        );
      }

      return jsonResponse({
        'data': department.toJson(),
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
  // POST /api/departments
  // Crear un departamento.
  // ---------------------------------

  router.post('/api/departments', (Request request) async {
    final parsed = await _readJsonBody(request);

    if (parsed.errorResponse != null) {
      return parsed.errorResponse!;
    }

    final body = parsed.data!;

    final deptNo = body['deptNo'];
    final name = body['name'];
    final location = body['location'];

    if (deptNo is! int ||
        name is! String ||
        location is! String) {
      return jsonResponse(
        {
          'error': 'Los campos deptNo, name y location son obligatorios.',
        },
        statusCode: 400,
      );
    }

    try {
      final department = await service.createDepartment(
        deptNo: deptNo,
        name: name,
        location: location,
      );

      return jsonResponse(
        {'data': department.toJson()},
        statusCode: 201,
        headers: {
          'location': '/api/departments/${department.deptNo}',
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
  // PUT /api/departments/:id
  // Actualizar un departamento.
  // ---------------------------------

  router.put('/api/departments/<id>', (
    Request request,
    String id,
  ) async {
    final deptNo = int.tryParse(id);

    if (deptNo == null) {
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
    final location = body['location'];

    if (name is! String || location is! String) {
      return jsonResponse(
        {
          'error': 'Los campos name y location son obligatorios.',
        },
        statusCode: 400,
      );
    }

    try {
      final department = await service.updateDepartment(
        deptNo: deptNo,
        name: name,
        location: location,
      );

      if (department == null) {
        return jsonResponse(
          {'error': 'Departamento no encontrado.'},
          statusCode: 404,
        );
      }

      return jsonResponse({
        'data': department.toJson(),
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
  stderr.writeln('Error en DepartmentsRepository/DepartmentsService: $error');

  // Departamento duplicado.
  if (error is ServerException && error.code == '23505') {
    return jsonResponse(
      {'error': 'Ya existe un departamento con ese identificador.'},
      statusCode: 409,
    );
  }

  // Error interno.
  return jsonResponse(
    {'error': 'Error interno del servidor.'},
    statusCode: 500,
  );
}
