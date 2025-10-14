<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">

<head>
    <meta charset="UTF-8">
    <title>Menú - EASY PAY</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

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
            width: 30rem;
        }

        h3 {
            font-weight: 600;
            color: #0246a5;
        }

        .btn-option {
            background: rgb(34, 156, 34);
            border: none;
            border-radius: 12px;
            padding: 12px;
            font-weight: 600;
            color: #fff;
            transition: background 0.3s ease;
            margin-bottom: 15px;
            width: 100%;
        }

        .btn-option:hover {
            background: #a6ec51;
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

        <img src="images/logo.png" alt="Logo" class="mb-4 mx-auto d-block" style="width: 50%; height: auto">

        <h3 class="mb-4">Menú Principal</h3>

        <div class="d-grid gap-3">
            <a href="registroVehiculo.jsp" class="btn btn-option">Registrar Vehículo</a>
            <a href="pagarFacturas.jsp" class="btn btn-option">Pagar Facturas</a>
            <a href="notificaciones.jsp" class="btn btn-option">Notificaciones</a>
            <a href="login.jsp" class="btn btn-secondary" style="border-radius: 12px;">Cerrar Sesión</a>
        </div>

    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>

</html>
