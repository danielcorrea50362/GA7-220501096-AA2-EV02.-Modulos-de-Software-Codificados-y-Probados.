package controlador;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/NotificacionesServlet")
public class NotificacionesServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String placa = request.getParameter("placa");

        List<String> listaNotificaciones = new ArrayList<>();
        switch (placa) {
            case "ABC123":
                listaNotificaciones.add("Tu vehículo con placa ABC123 está a punto de vencer el tiempo de gracia autorizado de parqueo.");
                listaNotificaciones.add("Se empieza a generar el cobro por uso de parqueo. Valor: $3.500 automóviles, $2.000 motocicletas.");
                listaNotificaciones.add("Tienes una factura pendiente de pago por $3.500.");
                listaNotificaciones.add("Pago recibido exitosamente por $3.500.");
                break;
            case "XYZ789":
                listaNotificaciones.add("Tu vehículo con placa AAG82D está a punto de vencer el tiempo de gracia autorizado de parqueo.");
                listaNotificaciones.add("Se empieza a generar el cobro por uso de parqueo. Valor: $3.500 automóviles, $2.000 motocicletas.");
                listaNotificaciones.add("Tienes una factura pendiente de pago por $2.000.");
                listaNotificaciones.add("Pago recibido exitosamente por $2.000.");
                break;
            default:
                listaNotificaciones.add("No se encontraron notificaciones para la placa seleccionada.");
        }

        request.setAttribute("mensaje", "Consulta realizada correctamente");
        request.setAttribute("tipoMensaje", "success");
        request.setAttribute("listaNotificaciones", listaNotificaciones);
        request.getRequestDispatcher("notificaciones.jsp").forward(request, response);
    }
}
