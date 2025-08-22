<?php include 'datos_formulario.php'; ?>
<link rel="stylesheet" href="estilos/formulario_estudiante.css">
<form action="inscribir_estudiante.php" method="POST">
  <input type="text" name="Nombres" placeholder="Nombre del estudiante" required />
  <input type="text" name="Apellidos" placeholder="Apellidos del estudiante" required />
  <input type="date" name="fecha_nacimiento" required />
  <input type="text" name="id_estudiante"  placeholder="Numero identificacion"  required />


  <select name="id_colegio" required>
    <option value="">Seleccione un colegio</option>
    <?php while ($fila = $colegio->fetch_assoc()): ?>
      <option value="<?= $fila['id_colegio'] ?>"><?= $fila['nombre'] ?></option>
    <?php endwhile; ?>
  </select> 

  <select name="id_grado" required>
    <option value="">Seleccione un grado</option>
    <?php while ($fila = $grado->fetch_assoc()): ?>
      <option value="<?= $fila['id_grado'] ?>"><?= $fila['nombre_grado'] ?></option>
    <?php endwhile; ?>
  </select>

 <select name="id_ano" required>
  <option value="">Seleccione un año</option>
  <?php while ($fila = $ano->fetch_assoc()): ?>
    <option value="<?= $fila['id_ano'] ?>"><?= $fila['nombre'] ?></option>
  <?php endwhile; ?>
</select>


  <input type="number" name="año" placeholder="Año de matrícula" required />
  <button type="submit">Inscribir Estudiante</button>
  <a href="index.php" class="button">Inicio</a>
</form>