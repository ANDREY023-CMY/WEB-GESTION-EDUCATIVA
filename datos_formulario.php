<?php
$conexion = new mysqli("localhost", "root", "", "gestioncolegios");
if ($conexion->connect_error) {
    die("Error de conexión: " . $conexion->connect_error);
}

$colegio = $conexion->query("SELECT id_colegio, nombre FROM colegio ORDER BY nombre");
$grado = $conexion->query("SELECT id_grado, nombre_grado FROM grado ORDER BY nombre_grado");
$ano = $conexion->query("SELECT id_ano, nombre FROM ano ORDER BY nombre");
$docente = $conexion->query( "SELECT id_docente, Nombres FROM docente");

?>
