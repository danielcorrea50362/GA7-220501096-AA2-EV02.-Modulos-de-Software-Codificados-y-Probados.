package controlador;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;



@WebServlet("/RegistrarVehiculoServlet")
public class RegistrarVehiculoServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String tipo = request.getParameter("tipo");
        String placa = request.getParameter("placa");
        String marca = request.getParameter("marca");
        String modelo = request.getParameter("modelo");
        String color = request.getParameter("color");
       
        if (tipo == null || placa == null || marca == null || modelo == null || color == null
                || tipo.isEmpty() || placa.isEmpty() || marca.isEmpty() || modelo.isEmpty() || color.isEmpty()) {

            request.setAttribute("mensaje", "Todos los campos son obligatorios");
            request.setAttribute("tipoMensaje", "danger");
            request.getRequestDispatcher("registroVehiculo.jsp").forward(request, response);
            return;
        }

        request.setAttribute("mensaje", "Vehículo registrado correctamente");
        request.setAttribute("tipoMensaje", "success");
        request.getRequestDispatcher("menu.jsp").forward(request, response);
    }
}

