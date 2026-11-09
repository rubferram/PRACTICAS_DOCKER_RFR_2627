
<?php
// Recoger los datos enviados mediante POST
$nombre = $_POST["nombre"] ?? "";
$correo = $_POST["correo"] ?? "";
$actividad = $_POST["actividad"] ?? "";
$turno = $_POST["turno"] ?? "";
$observaciones = $_POST["observaciones"] ?? "";

// Recoger los materiales seleccionados
$materiales = $_POST["material"] ?? [];

// Evitar insertar directamente datos del usuario en el HTML
function limpiar($dato) {
    return htmlspecialchars($dato, ENT_QUOTES, "UTF-8");
}

// Traducir el código de la actividad a un texto descriptivo
$actividades = [
    "robotica" => "Robótica",
    "desarrollovideojuegos" => "Desarrollo de videojuegos",
    "ciberseguridad" => "Ciberseguridad",
    "impresion3d" => "Diseño e impresión 3D"
];

$nombreActividad = $actividades[$actividad] ?? "No especificada";

// Traducir el turno
$turnos = [
    "mañana" => "Mañana",
    "tarde" => "Tarde"
];

$nombreTurno = $turnos[$turno] ?? "No especificado";

// Traducir los materiales seleccionados
$materialesDisponibles = [
    "portatil" => "Ordenador portátil",
    "auriculares" => "Auriculares",
    "escritura" => "Material de escritura"
];

$materialesSeleccionados = [];

foreach ($materiales as $material) {
    if (isset($materialesDisponibles[$material])) {
        $materialesSeleccionados[] = $materialesDisponibles[$material];
    }
}
?>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Datos recibidos</title>
    <link rel="stylesheet" href="estilos.css">
</head>

<body>

    <div class="contenedor">

        <h1>Datos recibidos</h1>

        <p class="descripcion">
            El servidor ha recibido los datos enviados desde el formulario.
        </p>

        <div class="resultado">

            <div class="dato">
                <span class="etiqueta">Nombre y apellidos:</span>
                <span><?= limpiar($nombre) ?></span>
            </div>

            <div class="dato">
                <span class="etiqueta">Correo electrónico:</span>
                <span><?= limpiar($correo) ?></span>
            </div>

            <div class="dato">
                <span class="etiqueta">Actividad:</span>
                <span><?= limpiar($nombreActividad) ?></span>
            </div>

            <div class="dato">
                <span class="etiqueta">Turno:</span>
                <span><?= limpiar($nombreTurno) ?></span>
            </div>

            <div class="dato">
                <span class="etiqueta">Material necesario:</span>
                <span>
                    <?php
                    if (count($materialesSeleccionados) > 0) {
                        echo limpiar(implode(", ", $materialesSeleccionados));
                    } else {
                        echo "Ninguno";
                    }
                    ?>
                </span>
            </div>

            <div class="dato">
                <span class="etiqueta">Observaciones:</span>
                <span><?= limpiar($observaciones) ?></span>
            </div>

        </div>

        <div class="botones">
            <a href="index.html" class="boton-enlace">
                Volver al formulario
            </a>
        </div>

        <p class="nota">
            Esta página se ha generado en el servidor mediante PHP.
        </p>

    </div>

</body>
</html>
