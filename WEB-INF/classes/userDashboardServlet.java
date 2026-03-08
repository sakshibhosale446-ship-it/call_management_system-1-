import java.io.IOException;
import java.sql.*;
import java.util.List;
import java.util.ArrayList;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;

@WebServlet("/userDashboard")
public class UserDashboardServlet extends HttpServlet {

protected void doGet(HttpServletRequest request, HttpServletResponse response)
throws ServletException, IOException {

HttpSession session = request.getSession(false);

if(session == null){
response.sendRedirect("/contact_management_system/login.html");
return;
}

int userId = (int) session.getAttribute("userId");

List<String> contacts = new ArrayList<>();

try{

Class.forName("org.postgresql.Driver");

Connection con = DriverManager.getConnection(
"jdbc:postgresql://localhost:5432/contact_managemet",
"postgres",
"postgres");

String sql = "SELECT name FROM contacts WHERE user_id=?";

PreparedStatement ps = con.prepareStatement(sql);
ps.setInt(1, userId);

ResultSet rs = ps.executeQuery();

while(rs.next()){
contacts.add(rs.getString("name"));
}

rs.close();
ps.close();
con.close();

request.setAttribute("contacts", contacts);

RequestDispatcher rd = request.getRequestDispatcher("index.jsp");
rd.forward(request,response);

}
catch(Exception e){
e.printStackTrace();
}

}
}
