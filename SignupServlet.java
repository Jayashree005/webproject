import java.io.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.sql.*;
@WebServlet("/SignupServlet")
public class SignupServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String username = request.getParameter("username");
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/smoothiemixr", "root", "root");

            PreparedStatement ps = con.prepareStatement("INSERT INTO smoothietable(username, email, password) VALUES(?, ?, ?)");
            ps.setString(1, username);
            ps.setString(2, email);
            ps.setString(3, password);

            int i = ps.executeUpdate();
            if (i > 0) {
                response.sendRedirect("index.jsp");
            } else {
                response.getWriter().println("<h3>Signup Failed. Try again!</h3><a href='signup.jsp'>Back</a>");
            }
            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
