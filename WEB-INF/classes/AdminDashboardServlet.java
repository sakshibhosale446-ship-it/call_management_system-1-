import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import javax.servlet.*;
import javax.servlet.http.*;

public class AdminDashboardServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || !"ADMIN".equals(session.getAttribute("role"))) {
            response.sendRedirect("/contact_management_system/login.html");
            return;
        }

        String url = "jdbc:postgresql://localhost:5432/contact_managemet";
        String dbUser = "postgres";
        String dbPass = "postgres";

        int totalUsers = 0;
        int totalContacts = 0;
        ArrayList<String[]> contactsPerUser = new ArrayList<>();

        try {
            Class.forName("org.postgresql.Driver");
            Connection con = DriverManager.getConnection(url, dbUser, dbPass);

            // TOTAL USERS
            Statement st1 = con.createStatement();
            ResultSet rs1 = st1.executeQuery("SELECT COUNT(*) FROM users");
            if (rs1.next()) totalUsers = rs1.getInt(1);

            // TOTAL CONTACTS
            Statement st2 = con.createStatement();
            ResultSet rs2 = st2.executeQuery("SELECT COUNT(*) FROM contacts");
            if (rs2.next()) totalContacts = rs2.getInt(1);

            // CONTACTS PER USER
            String sql =
                "SELECT u.username, COUNT(c.id) AS total " +
                "FROM users u LEFT JOIN contacts c ON u.id = c.user_id " +
                "GROUP BY u.username";

            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs3 = ps.executeQuery();

            while (rs3.next()) {
                String[] row = new String[2];
                row[0] = rs3.getString("username");
                row[1] = rs3.getString("total");
                contactsPerUser.add(row);
            }

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        request.setAttribute("totalUsers", totalUsers);
        request.setAttribute("totalContacts", totalContacts);
        request.setAttribute("contactsPerUser", contactsPerUser);

        request.getRequestDispatcher("adminDashboard.jsp")
               .forward(request, response);
    }
}
