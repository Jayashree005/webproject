import java.io.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.sql.*;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String username = request.getParameter("username");
        String password = request.getParameter("password");

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
             Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/smoothiemixr", "root", "root");
            PreparedStatement ps = con.prepareStatement("SELECT * FROM smoothietable WHERE username=? AND password=?");
            ps.setString(1, username);
            ps.setString(2, password);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                 HttpSession session = request.getSession();
                session.setAttribute("username", username);
                response.sendRedirect("page1.jsp");
            } else {
                response.getWriter().println("<h3>Invalid username or password</h3><a href='index.jsp'>Try again</a>");
            }

            con.close();
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("<h3>Something went wrong. Please try again later.</h3>");
        }
    }
}
