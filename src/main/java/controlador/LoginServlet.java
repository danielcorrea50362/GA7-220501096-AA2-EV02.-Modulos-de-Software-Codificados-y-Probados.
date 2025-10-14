package controlador;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet{
	private static final long serialVersionUID = 1L;

	 @Override
	    protected void doPost(HttpServletRequest request, HttpServletResponse response)
	            throws ServletException, IOException {

	        String usuario = request.getParameter("usuario");
	        String contrasena = request.getParameter("contrasena");

	        if ("admin".equals(usuario) && "1234".equals(contrasena)) {
	            response.sendRedirect("menu.jsp");
	        } else {
	            request.setAttribute("mensaje", "Usuario o contraseña incorrectos.");
	            request.getRequestDispatcher("login.jsp").forward(request, response);
	        }
	    }
}
