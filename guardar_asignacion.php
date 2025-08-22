<?php
include 'datos_formulario.php'; // conexión

if (isset($_POST['id_docente']) && isset($_POST['id_colegio'])) {
    $id_docente = (int)$_POST['id_docente'];
    $id_colegio = (int)$_POST['id_colegio'];

    $verificar = $conexion->prepare("SELECT * FROM docente_colegio WHERE id_docente = ? AND id_colegio = ?");
    if (!$verificar) {
        die("❌ Error en SELECT prepare: " . $conexion->error);
    }

    $verificar->bind_param("ii", $id_docente, $id_colegio);
    $verificar->execute();
    $resultado = $verificar->get_result();

    if ($resultado->num_rows > 0) {
        echo "⚠️ El docente ya está asignado a ese colegio.";
    } else {
        $stmt = $conexion->prepare("INSERT INTO docente_colegio (id_docente, id_colegio) VALUES (?, ?)");
        if (!$stmt) {
            die("❌ Error en INSERT prepare: " . $conexion->error);
        }

        $stmt->bind_param("ii", $id_docente, $id_colegio);

        if ($stmt->execute()) {
            echo "✅ Asignación realizada con éxito.";
        } else {
            echo "❌ Error al asignar: " . $stmt->error;
        }

        $stmt->close();
    }

    $verificar->close();
} else {
    echo "❌ Datos incompletos. Asegúrate de seleccionar un docente y un colegio.";
}

$conexion->close();
?>
