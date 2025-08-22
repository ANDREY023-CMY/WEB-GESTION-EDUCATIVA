<?php
include 'datos_formulario.php';
?>

<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8">
  <title>Asignar Docente a Colegio</title>
  <link rel="stylesheet" href="estilos/asignar_docente_colegio.css"> 
</head>
<body>
  <div class="form-container">
    <h2>Asignar Docente a Colegio</h2>
    <form action="guardar_asignacion.php" method="POST">
      <label>Docente:</label>
      <select name="id_docente" required>
        <option value="">Seleccione un docente</option>
        <?php while ($rowDocente = mysqli_fetch_assoc($docente)): ?>
          <option value="<?= $rowDocente['id_docente'] ?>"><?= $rowDocente['Nombres'] ?></option>
        <?php endwhile; ?>
      </select>

      <label>Colegio:</label>
      <select name="id_colegio" required>
        <option value="">Seleccione un colegio</option>
        <?php while ($rowColegio = mysqli_fetch_assoc($colegio)): ?>
          <option value="<?= $rowColegio['id_colegio'] ?>"><?= $rowColegio['nombre'] ?></option>
        <?php endwhile; ?>
      </select>

      <button type="submit">Asignar</button>
    </form>
  <a href="index.php" class="button">Inicio</a>

  </div>
</body>
</html>

