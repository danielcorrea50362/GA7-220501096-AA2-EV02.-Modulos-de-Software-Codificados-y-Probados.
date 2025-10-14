package controlador;

import java.io.IOException;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
@WebServlet("/RegistroUsuarioServlet")
public class RegistroUsuarioServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

    
        
        String tipoId = request.getParameter("tipoId");
        String correo = request.getParameter("correo");
        String confirmCorreo = request.getParameter("confirmCorreo");
        String contrasena = request.getParameter("contrasena");
        String confirmContrasena = request.getParameter("confirmContrasena");

        if (tipoId == null || tipoId.isEmpty()) {
            request.setAttribute("mensaje", "Por favor selecciona un tipo de identificación.");
            request.setAttribute("tipoMensaje", "danger");
            
        } else if (!correo.equals(confirmCorreo)) {
            request.setAttribute("mensaje", "Los correos no coinciden.");
            request.setAttribute("tipoMensaje", "danger");
           
        } else if (!contrasena.equals(confirmContrasena)) {
            request.setAttribute("mensaje", "Las contraseñas no coinciden.");
            request.setAttribute("tipoMensaje", "danger");
            
        } else {
            request.setAttribute("mensaje", "Registro exitoso. Bienvenido a EASY PAY.");
            request.setAttribute("tipoMensaje", "success"); 
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
        
        request.getRequestDispatcher("registroUsuario.jsp").forward(request, response);
    }
}
