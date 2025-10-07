import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;
import java.sql.*;

@WebServlet("/CheckAvailabilityServlet")
public class CheckAvailabilityServlet extends HttpServlet {
protected void doPost(HttpServletRequest request, HttpServletResponse response) throws
IOException {
response.setContentType("text/plain"); PrintWriter out = response.getWriter();
String field = request.getParameter("field"); String value = request.getParameter("value");
if (field == null || value == null) { out.print("Invalid request"); return;
}
try {
Class.forName("com.mysql.cj.jdbc.Driver"); Connection con = DriverManager.getConnection(
"jdbc:mysql://localhost:3306/smoothiemixr", "root", "root");
PreparedStatement ps;
if ("username".equals(field)) {
ps = con.prepareStatement("SELECT * FROM smoothietable WHERE username=?");
} else if ("email".equals(field)) {
ps = con.prepareStatement("SELECT * FROM smoothietable WHERE email=?");
} else {
out.print("Unknown field"); con.close();
return;
}

ps.setString(1, value);
ResultSet rs = ps.executeQuery();

if (rs.next()) {
out.print("taken");
} else {
out.print("available");
}
con.close();
} catch (Exception e) {
out.print("Error: " + e.getMessage());}}}
