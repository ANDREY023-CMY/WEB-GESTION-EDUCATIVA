<?php
include 'datos_formulario.php'; 

// Datos del formulario
$Nombres = $_POST['Nombres'];
$Apellidos = $_POST['Apellidos'];
$fecha_nacimiento = $_POST['fecha_nacimiento'];
$id_colegio = (int)$_POST['id_colegio'];
$id_ano = (int)$_POST['id_ano'];
$id_grado = (int)$_POST['id_grado'];
$id_estudiante = (int)$_POST['id_estudiante'];

// Validar que no exista el número de identificación
$verificar = mysqli_query($conexion, "SELECT * FROM estudiante WHERE id_estudiante = $id_estudiante");
if (mysqli_num_rows($verificar) > 0) {
    echo "❌ Ya existe un estudiante con ese número de identificación.";
    exit;
}

// Insertar estudiante
$sql_est = "INSERT INTO estudiante (id_estudiante, Nombres, Apellidos, fecha_nacimiento, id_colegio, id_ano, id_grado)
            VALUES ($id_estudiante, '$Nombres', '$Apellidos', '$fecha_nacimiento', $id_colegio, $id_ano, $id_grado)";

if (mysqli_query($conexion, $sql_est)) {
    echo "✅ Estudiante inscrito correctamente.";
} else {
    echo "❌ Error al registrar estudiante: " . mysqli_error($conexion);
}

mysqli_close($conexion);
?>
