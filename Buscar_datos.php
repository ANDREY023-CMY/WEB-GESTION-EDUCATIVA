<?php
include 'datos_formulario.php'; 

$ano = isset($_GET['id_ano']) ? (int)$_GET['id_ano'] : null;
$id_grado = isset($_GET['id_grado']) ? (int)$_GET['id_grado'] : null;
$id_colegio = isset($_GET['id_colegio']) ? (int)$_GET['id_colegio'] : null;
?>

<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8">
  <title>Consultas Educativas</title>
  <link rel="stylesheet" href="estilos/buscar_datos.css">
</head>
<body>
  <div class="form-container">
    <h2>Consultas</h2>
    <form method="GET">
      <label for="id_ano">Año:</label>
      <select name="id_ano">
        <option value="">Seleccione un año</option>
        <?php
        $anos = $conexion->query("SELECT id_ano, nombre FROM ano ORDER BY nombre");
        while ($a = $anos->fetch_assoc()): ?>
          <option value="<?= $a['id_ano'] ?>" <?= ($ano == $a['id_ano']) ? 'selected' : '' ?>>
            <?= $a['nombre'] ?>
          </option>
        <?php endwhile; ?>
      </select>

      <label for="id_grado">Grado:</label>
      <select name="id_grado">
        <option value="">Seleccione un grado</option>
        <?php
        $grados = $conexion->query("SELECT id_grado, nombre_grado FROM grado ORDER BY nombre_grado");
        while ($g = $grados->fetch_assoc()): ?>
          <option value="<?= $g['id_grado'] ?>" <?= ($id_grado == $g['id_grado']) ? 'selected' : '' ?>>
            <?= $g['nombre_grado'] ?>
          </option>
        <?php endwhile; ?>
      </select>

      <label for="id_colegio">Colegio:</label>
      <select name="id_colegio">
        <option value="">Seleccione un colegio</option>
        <?php
        $colegios = $conexion->query("SELECT id_colegio, nombre FROM colegio ORDER BY nombre");
        while ($c = $colegios->fetch_assoc()): ?>
          <option value="<?= $c['id_colegio'] ?>" <?= ($id_colegio == $c['id_colegio']) ? 'selected' : '' ?>>
            <?= $c['nombre'] ?>
          </option>
        <?php endwhile; ?>
      </select>

      <button type="submit">Buscar</button>
      <a href="index.php" class="button">Inicio</a>
    </form>
  </div>

  <?php if ($ano || $id_grado || $id_colegio): ?>
    <div class="results">
      <?php
      echo '<div class="result-section">';
      echo '<h3>Estudiantes encontrados</h3>';

      $condiciones = [];
      if ($id_grado) $condiciones[] = "id_grado = $id_grado";
      if ($id_colegio) $condiciones[] = "id_colegio = $id_colegio";
      if ($ano) $condiciones[] = "id_ano = $ano";

      $filtro = implode(" AND ", $condiciones);
      $query = "SELECT Nombres, Apellidos, id_colegio FROM estudiante";
      if (!empty($filtro)) {
        $query .= " WHERE $filtro";
      }

      $res = $conexion->query($query);

      if (!$res) {
        echo "<p>Error en la consulta: " . $conexion->error . "</p>";
      } elseif ($res->num_rows === 0) {
        echo "<div class='result-block'><p>No se encontraron estudiantes con los filtros seleccionados.</p></div>";
      } else {
        $contador = 0;
        while ($row = $res->fetch_assoc()) {
          $contador++;
          $colegioNombre = '';
          if ($row['id_colegio']) {
            $nombreColegio = $conexion->query("SELECT nombre FROM colegio WHERE id_colegio = {$row['id_colegio']}")->fetch_assoc();
            $colegioNombre = $nombreColegio ? ' - Colegio: ' . $nombreColegio['nombre'] : '';
          }

          echo '<div class="result-block"><p>' . $row['Nombres'] . ' ' . $row['Apellidos'] . $colegioNombre . '</p></div>';
        }

        echo "<p><strong>Total de estudiantes encontrados: $contador</strong></p>";
      }

      echo '</div>';

      // Mostrar docentes asignados al colegio seleccionado
      if ($id_colegio) {
        echo '<div class="result-section">';
        echo '<h3>Docentes asignados al colegio seleccionado</h3>';

        $queryDocentes = "
          SELECT d.Nombres
          FROM docente_colegio dc
          JOIN docente d ON dc.id_docente = d.id_docente
          WHERE dc.id_colegio = $id_colegio
        ";

        $resDocentes = $conexion->query($queryDocentes);

        if (!$resDocentes) {
          echo "<p>Error al obtener docentes: " . $conexion->error . "</p>";
        } elseif ($resDocentes->num_rows === 0) {
          echo "<div class='result-block'><p>No hay docentes asignados a este colegio.</p></div>";
        } else {
          while ($doc = $resDocentes->fetch_assoc()) {
            echo '<div class="result-block"><p>' . $doc['Nombres'] .  '</p></div>';
          }
        }

        echo '</div>';
      }
      ?>
    </div>
  <?php endif; ?>

<?php $conexion->close(); ?>
</body>
</html>
