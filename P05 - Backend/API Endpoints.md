# Documentacion de empleados y departamentos

Esta documentacion describe los endpoints implementados en:

- `api/lib/routes/employee_routes.dart`
- `api/lib/routes/department_routes.dart`

## Informacion general

- Base URL: `http://localhost:8080`
- Formato de entrada y salida: JSON
- Las peticiones que incluyen cuerpo deben usar `Content-Type: application/json`
- Los identificadores de rutas deben ser enteros positivos

## Respuestas comunes

| Estado | Significado |
|---|---|
| `400 Bad Request` | El identificador, el cuerpo JSON o los datos no son validos |
| `404 Not Found` | No existe el empleado o departamento solicitado |
| `409 Conflict` | Ya existe un registro con un dato unico duplicado |
| `415 Unsupported Media Type` | Falta `Content-Type: application/json` |
| `500 Internal Server Error` | Error interno del servidor o de la base de datos |

Las respuestas de error tienen el formato:

```json
{
  "error": "Descripcion del error"
}
```

# Empleados

## Modelo de empleado

```json
{
  "id": 1,
  "name": "John",
  "surname1": "Smith",
  "surname2": "Brown",
  "phone": "600123456",
  "job": "Developer",
  "email": "john.smith@email.com",
  "deptNo": 10
}
```

| Campo | Tipo | Obligatorio | Validacion |
|---|---|---|---|
| `id` | entero | Solo en respuestas | Identificador generado |
| `name` | string | Si | Sin espacios vacios; maximo 50 caracteres |
| `surname1` | string | Si | Sin espacios vacios; maximo 50 caracteres |
| `surname2` | string | Si | Sin espacios vacios; maximo 50 caracteres |
| `phone` | string | Si | Sin espacios vacios; maximo 20 caracteres |
| `job` | string | Si | Sin espacios vacios; maximo 50 caracteres |
| `email` | string | Si | Formato de correo valido; maximo 100 caracteres |
| `deptNo` | entero o `null` | No | Entero positivo; debe referenciar un departamento existente |

## Obtener todos los empleados

```http
GET /api/employees
```

Respuesta exitosa:

```json
{
  "total": 1,
  "data": [
    {
      "id": 1,
      "name": "John",
      "surname1": "Smith",
      "surname2": "Brown",
      "phone": "600123456",
      "job": "Developer",
      "email": "john.smith@email.com",
      "deptNo": 10
    }
  ]
}
```

Estados: `200 OK`, `500 Internal Server Error`.

## Obtener un empleado por identificador

```http
GET /api/employees/{id}
```

Ejemplo:

```http
GET /api/employees/1
```

Respuesta exitosa:

```json
{
  "data": {
    "id": 1,
    "name": "John",
    "surname1": "Smith",
    "surname2": "Brown",
    "phone": "600123456",
    "job": "Developer",
    "email": "john.smith@email.com",
    "deptNo": 10
  }
}
```

Estados:

- `200 OK`: empleado encontrado
- `400 Bad Request`: identificador no valido
- `404 Not Found`: empleado no encontrado
- `500 Internal Server Error`

## Crear un empleado

```http
POST /api/employees
Content-Type: application/json
```

Cuerpo:

```json
{
  "name": "John",
  "surname1": "Smith",
  "surname2": "Brown",
  "phone": "600123456",
  "job": "Developer",
  "email": "john.smith@email.com",
  "deptNo": 10
}
```

Todos los campos del cuerpo son obligatorios, excepto `deptNo`, que puede ser `null`.

Respuesta exitosa:

```json
{
  "data": {
    "id": 1,
    "name": "John",
    "surname1": "Smith",
    "surname2": "Brown",
    "phone": "600123456",
    "job": "Developer",
    "email": "john.smith@email.com",
    "deptNo": 10
  }
}
```

La cabecera `Location` apunta a `/api/employees/{id}`.

Estados:

- `201 Created`: empleado creado
- `400 Bad Request`: cuerpo, campos o departamento invalidos
- `409 Conflict`: datos duplicados, como el correo electronico
- `415 Unsupported Media Type`: falta `application/json`
- `500 Internal Server Error`

## Actualizar un empleado

```http
PUT /api/employees/{id}
Content-Type: application/json
```

Ejemplo:

```json
{
  "name": "John",
  "surname1": "Smith",
  "surname2": "Brown",
  "phone": "611223344",
  "job": "Senior Developer",
  "email": "john.smith@email.com",
  "deptNo": 10
}
```

Todos los campos son obligatorios. `deptNo` puede ser `null` o el identificador de un departamento existente.

Respuesta exitosa:

```json
{
  "data": {
    "id": 1,
    "name": "John",
    "surname1": "Smith",
    "surname2": "Brown",
    "phone": "611223344",
    "job": "Senior Developer",
    "email": "john.smith@email.com",
    "deptNo": 10
  }
}
```

Estados:

- `200 OK`: empleado actualizado
- `400 Bad Request`: identificador, cuerpo, campos o departamento invalidos
- `404 Not Found`: empleado no encontrado
- `409 Conflict`: datos duplicados
- `415 Unsupported Media Type`: falta `application/json`
- `500 Internal Server Error`

# Departamentos

## Modelo de departamento

```json
{
  "deptNo": 10,
  "name": "Information Technology",
  "location": "Madrid"
}
```

| Campo | Tipo | Obligatorio | Validacion |
|---|---|---|---|
| `deptNo` | entero | Si al crear | Entero positivo |
| `name` | string | Si | Sin espacios vacios; maximo 50 caracteres |
| `location` | string | Si | Sin espacios vacios; maximo 100 caracteres |

## Obtener todos los departamentos

```http
GET /api/departments
```

Respuesta exitosa:

```json
{
  "total": 1,
  "data": [
    {
      "deptNo": 10,
      "name": "Information Technology",
      "location": "Madrid"
    }
  ]
}
```

Estados: `200 OK`, `500 Internal Server Error`.

## Obtener un departamento por identificador

```http
GET /api/departments/{id}
```

Ejemplo:

```http
GET /api/departments/10
```

Respuesta exitosa:

```json
{
  "data": {
    "deptNo": 10,
    "name": "Information Technology",
    "location": "Madrid"
  }
}
```

Estados:

- `200 OK`: departamento encontrado
- `400 Bad Request`: identificador no valido
- `404 Not Found`: departamento no encontrado
- `500 Internal Server Error`

## Crear un departamento

```http
POST /api/departments
Content-Type: application/json
```

Cuerpo:

```json
{
  "deptNo": 40,
  "name": "Marketing",
  "location": "Valencia"
}
```

Respuesta exitosa:

```json
{
  "data": {
    "deptNo": 40,
    "name": "Marketing",
    "location": "Valencia"
  }
}
```

La cabecera `Location` apunta a `/api/departments/{deptNo}`.

Estados:

- `201 Created`: departamento creado
- `400 Bad Request`: cuerpo, campos o identificador invalidos
- `409 Conflict`: ya existe un departamento con ese `deptNo`
- `415 Unsupported Media Type`: falta `application/json`
- `500 Internal Server Error`

## Actualizar un departamento

```http
PUT /api/departments/{id}
Content-Type: application/json
```

Ejemplo:

```json
{
  "name": "Information Technology",
  "location": "Madrid"
}
```

El campo `deptNo` no puede modificarse mediante este endpoint. `name` y `location` son obligatorios.

Respuesta exitosa:

```json
{
  "data": {
    "deptNo": 10,
    "name": "Information Technology",
    "location": "Madrid"
  }
}
```

Estados:

- `200 OK`: departamento actualizado
- `400 Bad Request`: identificador, cuerpo o campos invalidos
- `404 Not Found`: departamento no encontrado
- `415 Unsupported Media Type`: falta `application/json`
- `500 Internal Server Error`
