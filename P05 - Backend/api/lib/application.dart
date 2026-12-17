import 'package:shelf/shelf.dart';
import 'package:shelf_router/shelf_router.dart';

import 'routes/health_routes.dart';
import 'routes/employee_routes.dart';
import 'routes/department_routes.dart';

import 'services/employees_service.dart';
import 'services/departments_service.dart';

Handler createHandler({
  required EmployeesService employeesService,
  required DepartmentsService departmentsService,
}) {
  // Crear el router.
  final router = Router(
    notFoundHandler: (Request request) {
      return Response(
        404,
        body: 'Ruta no encontrada: /${request.url.path}',
      );
    },
  );

  // Registrar las rutas.
  registerHealthRoutes(router);

  registerEmployeeRoutes(
    router,
    employeesService,
  );

  registerDepartmentRoutes(
    router,
    departmentsService,
  );

  // Construir la aplicación Shelf.
  return const Pipeline()
      .addMiddleware(logRequests())
      .addHandler(router.call);
}
