<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">

<head>
  <meta charset="UTF-8" />
  <title>Registrar Vehículo - EASY PAY</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />

  <style>
    input[type=number]::-webkit-inner-spin-button,
    input[type=number]::-webkit-outer-spin-button {
      -webkit-appearance: none;
      margin: 0;
    }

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
      width: 42rem;
    }

    h3 {
      font-weight: 600;
      color: #0246a5;
    }

    .form-control,
    .form-select {
      border-radius: 10px;
      border: 1px solid #ced4da;
      padding: 10px;
      transition: all 0.3s ease;
    }

    .form-control:focus,
    .form-select:focus {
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
  <div class="card shadow p-5">
    <div class="row align-items-center mb-3">
      <div class="col-md-6 text-center">
        <img src="images/logo.png" alt="Logo" class="img-fluid" style="max-width: 100%; height: auto;" />
      </div>

      <div class="col-md-6 text-center">
        <h3 class="mb-2">Registrar Vehículo</h3>
        <a href="menu.jsp">Volver al menú</a>
      </div>
    </div>

    <div class="row">
      <div class="col-12 text-center">
        <div id="alertContainer" class="mt-2"></div>
      </div>
    </div>

    <form id="formVehiculo" method="post" action="RegistrarVehiculoServlet">
      <div class="row mb-3">
        <div class="col-md-6">
          <label for="tipo" class="form-label fw-bold">Tipo de vehículo</label>
          <select class="form-select" id="tipo" name="tipo" required>
            <option selected disabled>Selecciona</option>
            <option value="Vehículo">Vehículo</option>
            <option value="Motocicleta">Motocicleta</option>
          </select>
        </div>
        <div class="col-md-6">
          <label for="placa" class="form-label fw-bold">Placa</label>
          <input type="text" class="form-control" id="placa" name="placa" placeholder="Ej: ABC123" required>
        </div>
      </div>

      <div class="row mb-3">
        <div class="col-md-6">
          <label for="marca" class="form-label fw-bold">Marca</label>
          <input type="text" class="form-control" id="marca" name="marca" placeholder="Ej: Renault" required>
        </div>
        <div class="col-md-6">
          <label for="modelo" class="form-label fw-bold">Modelo</label>
          <input type="number" class="form-control" id="modelo" name="modelo" placeholder="Ej: 2020" required>
        </div>
      </div>

      <div class="row mb-3">
        <div class="col-md-6">
          <label for="color" class="form-label fw-bold">Color</label>
          <input type="text" class="form-control" id="color" name="color" placeholder="Ej: Rojo" required>
        </div>
        <div class="col-md-6 d-flex align-items-end">
          <button type="submit" class="btn btn-primary w-100">Registrar Vehículo</button>
        </div>
      </div>
    </form>
  </div>

  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

  <script>
    document.querySelectorAll('input[type="number"]').forEach(input => {
      input.addEventListener("keydown", function (e) {
        if (["e", "E", "+", "-", "."].includes(e.key)) {
          e.preventDefault();
        }
      });
    });
  </script>
</body>

</html>