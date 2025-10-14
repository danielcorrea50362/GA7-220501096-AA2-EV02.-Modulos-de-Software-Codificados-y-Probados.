package controlador;

import java.io.IOException;
import java.util.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/PagarFacturasServlet")
public class PagarFacturasServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String accion = request.getParameter("accion");
        String placa = request.getParameter("placa");

        if (placa != null) {
            request.setAttribute("placaSeleccionada", placa);
        }

        Map<String, List<String[]>> facturasPorPlaca = new HashMap<>();
        facturasPorPlaca.put("ABC123", Arrays.<String[]>asList(new String[]{"#F001", "$5.000", "2025-06-15"}));
        facturasPorPlaca.put("XYZ789", Arrays.<String[]>asList(new String[]{"#F002", "$3.500", "2025-06-16"}));

        if ("buscar".equals(accion)) {
            if (placa == null || placa.isEmpty()) {
                request.setAttribute("mensaje", "Por favor selecciona una placa.");
                request.setAttribute("tipoMensaje", "danger");
            } else if (facturasPorPlaca.containsKey(placa)) {
                request.setAttribute("listaFacturas", facturasPorPlaca.get(placa));
                request.setAttribute("mensaje", "Facturas encontradas correctamente.");
                request.setAttribute("tipoMensaje", "success");
            } else {
                request.setAttribute("mensaje", "No se encontraron facturas para la placa seleccionada.");
                request.setAttribute("tipoMensaje", "warning");
            }
            request.getRequestDispatcher("pagarFacturas.jsp").forward(request, response);
            return;
        }

        if ("pagar".equals(accion)) {
            String[] seleccionadas = request.getParameterValues("facturaSeleccionada");
            if (seleccionadas == null || seleccionadas.length == 0) {
                request.setAttribute("mensaje", "Selecciona al menos una factura para pagar.");
                request.setAttribute("tipoMensaje", "danger");
            } else {
                request.setAttribute("mensaje", "Pago procesado con éxito.");
                request.setAttribute("tipoMensaje", "success");
            }
            request.getRequestDispatcher("pagarFacturas.jsp").forward(request, response);
        }
    }
}
