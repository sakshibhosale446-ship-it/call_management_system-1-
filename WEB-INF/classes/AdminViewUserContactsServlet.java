import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import javax.servlet.*;
import javax.servlet.http.*;

public class AdminViewUserContactsServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || !"ADMIN".equals(session.getAttribute("role"))) {
            response.sendRedirect("/contact_management_system/login.html");
            return;
        }

        String username = request.getParameter("username");

        String url = "jdbc:postgresql://localhost:5432/contact_managemet";
        String dbUser = "postgres";
        String dbPass = "postgres";

        ArrayList<String[]> contacts = new ArrayList<>();
        int userId = 0;

        try {
            Class.forName("org.postgresql.Driver");
            Connection con = DriverManager.getConnection(url, dbUser, dbPass);

            // GET USER ID
            PreparedStatement ps1 =
                con.prepareStatement("SELECT id FROM users WHERE username=?");
            ps1.setString(1, username);
            ResultSet rs1 = ps1.executeQuery();

            if (rs1.next()) {
                userId = rs1.getInt("id");
            }

            // GET CONTACTS
            PreparedStatement ps2 =
                con.prepareStatement(
                    "SELECT * FROM contacts WHERE user_id=?");
            ps2.setInt(1, userId);
            ResultSet rs2 = ps2.executeQuery();

            while (rs2.next()) {
                String[] row = new String[6];
                row[0] = rs2.getString("id");
                row[1] = rs2.getString("name");
                row[2] = rs2.getString("phone");
                row[3] = rs2.getString("email");
                row[4] = rs2.getString("address");
                row[5] = rs2.getString("notes");
                contacts.add(row);
            }

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        request.setAttribute("username", username);
        request.setAttribute("userId", userId);
        request.setAttribute("contacts", contacts);

        request.getRequestDispatcher("adminUserContacts.jsp")
               .forward(request, response);
    }
}
