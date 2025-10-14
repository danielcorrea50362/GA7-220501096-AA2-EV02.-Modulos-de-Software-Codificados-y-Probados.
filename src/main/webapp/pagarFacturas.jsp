<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">

<head>
<meta charset="UTF-8" />
<title>Pagar Facturas - EASY PAY</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
	rel="stylesheet" />
<style>
input[type=number]::-webkit-inner-spin-button, input[type=number]::-webkit-outer-spin-button
	{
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

.form-control, .form-select {
	border-radius: 10px;
	border: 1px solid #ced4da;
	padding: 10px;
	transition: all 0.3s ease;
}

.form-control:focus, .form-select:focus {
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

.btn-success {
	border-radius: 12px;
	font-weight: 600;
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

<body
	class="bg-light d-flex justify-content-center align-items-center vh-100">
	<div class="card shadow p-5">

		<div class="row align-items-center mb-3">
			<div class="col-md-6 text-center">
				<img src="images/logo.png" alt="Logo EASY PAY" class="img-fluid"
					style="max-width: 120px; height: auto" />
			</div>
			<div class="col-md-6 text-center">
				<h3 class="mb-2">Consulta y Pago</h3>
				<p class="mb-1">Revisa y paga tus facturas</p>
				<a href="menu.jsp">Volver al menú</a>
			</div>
		</div>

		<div class="row">
			<div class="col-12 text-center">
				<%
				String mensaje = (String) request.getAttribute("mensaje");
				String tipoMensaje = (String) request.getAttribute("tipoMensaje");
				if (mensaje != null && tipoMensaje != null) {
				%>
				<div
					class="alert alert-<%=tipoMensaje%> py-2 mt-2 d-inline-block text-center"
					style="min-width: 250px;">
					<%=mensaje%>
				</div>
				<%
				}
				%>
			</div>
		</div>

		<form method="post" action="PagarFacturasServlet">
			<div class="mb-3">
				<label for="placa" class="form-label fw-bold">Selecciona una
					placa</label> <select class="form-select" id="placa" name="placa" required>
					<option selected disabled>Selecciona una placa</option>
					<option value="ABC123"
						<%="ABC123".equals(request.getAttribute("placaSeleccionada")) ? "selected" : ""%>>ABC123</option>
					<option value="XYZ789"
						<%="XYZ789".equals(request.getAttribute("placaSeleccionada")) ? "selected" : ""%>>XYZ789</option>
				</select>
			</div>

			<div class="mb-4 d-flex justify-content-end">
				<button type="submit" name="accion" value="buscar"
					class="btn btn-primary">Buscar Facturas</button>
			</div>

			<%
			java.util.List<String[]> facturas = (java.util.List<String[]>) request.getAttribute("listaFacturas");
			if (facturas != null && !facturas.isEmpty()) {
			%>
			<div class="table-responsive mb-3">
				<table class="table table-bordered">
					<thead class="table-light text-center">
						<tr>
							<th>Seleccionar</th>
							<th>ID Factura</th>
							<th>Valor</th>
							<th>Fecha</th>
						</tr>
					</thead>
					<tbody>
						<%
						for (String[] f : facturas) {
						%>
						<tr>
							<td class="text-center"><input type="checkbox"
								name="facturaSeleccionada" value="<%=f[0]%>" /></td>
							<td><%=f[0]%></td>
							<td><%=f[1]%></td>
							<td><%=f[2]%></td>
						</tr>
						<%
						}
						%>
					</tbody>
				</table>
			</div>

			<div class="d-grid">
				<button type="submit" name="accion" value="pagar"
					class="btn btn-success">Pagar Facturas Seleccionadas</button>
			</div>
			<%
			}
			%>
		</form>
	</div>
</body>
</html>
