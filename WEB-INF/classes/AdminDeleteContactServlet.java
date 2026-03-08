import java.io.IOException;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.http.*;

public class AdminDeleteContactServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || !"ADMIN".equals(session.getAttribute("role"))) {
            response.sendRedirect("/contact_management_system/login.html");
            return;
        }

        String contactId = request.getParameter("id");
        String username = request.getParameter("username");

        String url = "jdbc:postgresql://localhost:5432/contact_managemet";
        String dbUser = "postgres";
        String dbPass = "postgres";

        try {
            Class.forName("org.postgresql.Driver");
            Connection con = DriverManager.getConnection(url, dbUser, dbPass);

            PreparedStatement ps = con.prepareStatement("DELETE FROM contacts WHERE id=?");
            ps.setInt(1, Integer.parseInt(contactId));
            ps.executeUpdate();

            con.close();

            response.sendRedirect("/contact_management_system/adminViewContacts?username=" + username);

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("/contact_management_system/adminDashboard");
        }
    }
}
