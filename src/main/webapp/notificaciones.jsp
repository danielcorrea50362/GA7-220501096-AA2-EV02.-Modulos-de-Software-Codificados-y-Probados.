<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">

<head>
  <meta charset="UTF-8" />
  <title>Notificaciones - EASY PAY</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
  <style>
    h3 {
      font-weight: 600;
      color: #0d6efd;
    }
    a {
      color: #0056b3;
      font-weight: 500;
      text-decoration: none;
    }
    a:hover {
      text-decoration: underline;
    }
  </style>
</head>

<body class="bg-light d-flex justify-content-center align-items-center vh-100">
  <div class="card shadow p-5" style="width: 42rem; border-radius: 1.5rem;">
    <div class="row align-items-center mb-3">
      <div class="col-md-6 text-center">
        <img src="images/logo.png" alt="Logo EASY PAY" class="img-fluid" style="max-width: 100%; height: auto" />
      </div>
      <div class="col-md-6 d-flex flex-column justify-content-center align-items-center text-center">
        <h3 class="mb-2">Notificaciones</h3>
        <p class="mb-1">Consulta tus avisos y recordatorios</p>
        <a href="menu.jsp">Volver al menú</a>
      </div>
    </div>

    <div class="row">
      <div class="col-12 text-center">
        <div id="alert-container" class="mt-2">
          <% 
            String mensaje = (String) request.getAttribute("mensaje");
            String tipoMensaje = (String) request.getAttribute("tipoMensaje"); // success, danger, warning, info
            if (mensaje != null && tipoMensaje != null) { 
          %>
            <div class="alert alert-<%= tipoMensaje %> alert-dismissible fade show" role="alert">
              <%= mensaje %>
              <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Cerrar"></button>
            </div>
          <% } %>
        </div>
      </div>
    </div>

    <form id="formNotificaciones" method="post" action="NotificacionesServlet">
      <div class="mb-4">
        <label for="placa" class="form-label fw-bold">Número de placa</label>
        <select class="form-select" id="placa" name="placa" required>
          <option selected disabled value="">Selecciona una placa</option>
          <option value="ABC123" <%= "ABC123".equals(request.getAttribute("placaSeleccionada")) ? "selected" : "" %>>ABC123</option>
          <option value="XYZ789" <%= "XYZ789".equals(request.getAttribute("placaSeleccionada")) ? "selected" : "" %>>AAG82D</option>
        </select>
      </div>

      <div class="d-grid mt-4">
        <button class="btn btn-primary" type="submit">Consultar notificaciones</button>
      </div>
    </form>

    <div id="listaNotificaciones" class="mt-4">
      <% 
        java.util.List<String> lista = (java.util.List<String>) request.getAttribute("listaNotificaciones");
        if (lista != null) {
          for (String notificacion : lista) {
      %>
            <div class="alert alert-info"><%= notificacion %></div>
      <%    
          }
        }
      %>
    </div>
  </div>

  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
