<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8">
  <title>Registro - EASY PAY</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

  <style>
    input[type=number]::-webkit-inner-spin-button,
    input[type=number]::-webkit-outer-spin-button {
      -webkit-appearance: none;
      margin: 0;
    }

    body {
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
      background: #f4f7fb;
    }

    .card {
      border-radius: 20px;
      border: none;
      background: #fff;
      box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
      width: 42rem;
    }

    h3 {
      font-weight: 600;
      color: #0246a5;
    }

    .btn-primary {
      background: #0056b3;
      border: none;
      border-radius: 12px;
      padding: 10px;
      font-weight: 600;
      transition: background 0.3s ease;
    }

    .btn-primary:hover {
      background: #004099;
    }
  </style>
</head>

<body class="bg-light d-flex justify-content-center align-items-center vh-100">
  <div class="card shadow p-5">

    <div class="row align-items-center mb-4">
      <div class="col-md-6 text-center">
        <img src="images/logo.png" alt="Logo EASY PAY" class="img-fluid" style="max-width: 120px; height: auto;">
      </div>
      <div class="col-md-6 text-center">
        <h3 class="mb-2">Crea tu cuenta</h3>
        <p class="mb-1">¿Ya tienes una cuenta?</p>
        <a href="login.jsp">Iniciar sesión</a>
      </div>
    </div>

    <div class="text-center mb-3">
      <%
        String mensaje = (String) request.getAttribute("mensaje");
        String tipoMensaje = (String) request.getAttribute("tipoMensaje");
        if (mensaje != null && tipoMensaje != null) {
      %>
        <div class="alert alert-<%= tipoMensaje %> alert-dismissible fade show" role="alert">
          <%= mensaje %>
          <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Cerrar"></button>
        </div>
      <% } %>
    </div>

    <form method="post" action="RegistroUsuarioServlet">
      <div class="row mb-3">
        <div class="col-md-6">
          <label class="form-label fw-bold">Nombres</label>
          <input type="text" class="form-control" name="nombre" required>
        </div>
        <div class="col-md-6">
          <label class="form-label fw-bold">Apellidos</label>
          <input type="text" class="form-control" name="apellido" required>
        </div>
      </div>

      <div class="row mb-3">
        <div class="col-md-6">
          <label class="form-label fw-bold">Tipo de identificación</label>
          <select class="form-select" name="tipoId" required>
            <option value="" selected disabled>Selecciona</option>
            <option value="CC">Cédula de ciudadanía</option>
            <option value="TI">Tarjeta de identidad</option>
            <option value="CE">Cédula de extranjería</option>
            <option value="PP">Pasaporte</option>
          </select>
        </div>
        <div class="col-md-6">
          <label class="form-label fw-bold">Número de identificación</label>
          <input type="number" class="form-control" name="numId" required>
        </div>
      </div>

      <div class="row mb-3">
        <div class="col-md-6">
          <label class="form-label fw-bold">Celular</label>
          <input type="number" class="form-control" name="celular" required>
        </div>
        <div class="col-md-6">
          <label class="form-label fw-bold">Correo electrónico</label>
          <input type="email" class="form-control" name="correo" required>
        </div>
      </div>

      <div class="row mb-3">
        <div class="col-md-6">
          <label class="form-label fw-bold">Confirmar correo electrónico</label>
          <input type="email" class="form-control" name="confirmCorreo" required>
        </div>
        <div class="col-md-6">
          <label class="form-label fw-bold">Contraseña</label>
          <input type="password" class="form-control" name="contrasena" required>
        </div>
      </div>

      <div class="row mb-4">
        <div class="col-md-6">
          <label class="form-label fw-bold">Confirmar contraseña</label>
          <input type="password" class="form-control" name="confirmContrasena" required>
        </div>
        <div class="col-md-6 d-flex align-items-end">
          <button type="submit" class="btn btn-primary w-100">Registrarme</button>
        </div>
      </div>
    </form>
  </div>

  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
