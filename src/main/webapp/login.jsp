<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="es">

<head>
  <meta charset="UTF-8" />
  <title>Login - EASY PAY</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
  <style>
    body {
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
      background: #f4f7fb;
      margin: 0;
      padding: 0;
    }

    .card {
      border-radius: 20px;
      border: none;
      background: #fff;
      box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
      width: 32rem;
    }

    h3 {
      font-weight: 600;
      color: #0246a5;
    }

    .form-control {
      border-radius: 10px;
      border: 1px solid #ced4da;
      padding: 10px;
      transition: all 0.3s ease;
    }

    .form-control:focus {
      border-color: #0056b3;
      box-shadow: 0 0 8px rgba(0, 86, 179, 0.3);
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

    a {
      color: #0056b3;
      font-weight: 500;
      text-decoration: none;
    }

    a:hover {
      text-decoration: underline;
    }

    @media (max-width: 768px) {
      .card {
        width: 95% !important;
        padding: 20px;
      }
    }
  </style>
</head>

<body class="bg-light d-flex justify-content-center align-items-center vh-100">
  <div class="card shadow p-5 text-center">

    <img src="images/logo.png" alt="Logo EASY PAY" class="mb-3 mx-auto d-block" style="width: 50%; height: auto" />

    <h3 class="mb-4">Ingresa con tu usuario</h3>

    <div id="alert-container" class="mt-2">
      <% String mensaje = (String) request.getAttribute("mensaje");
         if (mensaje != null) { %>
         <div class="alert alert-danger py-2 mt-2"><%= mensaje %></div>
      <% } %>
    </div>

    <form action="LoginServlet" method="post">
      <div class="mb-3 text-start">
        <label for="usuario" class="form-label fw-bold">Usuario</label>
        <input type="text" class="form-control" id="usuario" name="usuario" placeholder="Ingresa tu usuario" required>
      </div>
      <div class="mb-3 text-start">
        <label for="contrasena" class="form-label fw-bold">Contraseña</label>
        <input type="password" class="form-control" id="contrasena" name="contrasena" placeholder="Ingresa tu contraseña" required>
      </div>

      <button type="submit" class="btn btn-primary w-100">Iniciar sesión</button>
    </form>

    <div class="mt-3">
      <a href="#">¿Olvidaste tu contraseña?</a>
    </div>

    <div class="mt-2">
      <span>¿No tienes una cuenta?</span>
      <a href="registroUsuario.jsp">Regístrate</a>
    </div>
  </div>
</body>

</html>
