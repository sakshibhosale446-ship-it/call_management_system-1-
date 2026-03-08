import java.io.IOException;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.http.*;

public class AddContactServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("username") == null) {
            response.sendRedirect("/contact_management_system/login.html");
            return;
        }

        String username = (String) session.getAttribute("username");

        String name = request.getParameter("name");
        String phone = request.getParameter("phone");
        String email = request.getParameter("email");
        String address = request.getParameter("address");
        String dob = request.getParameter("dob");
        String notes = request.getParameter("notes");

        String url = "jdbc:postgresql://localhost:5432/contact_managemet";
        String dbUser = "postgres";
        String dbPass = "postgres";

        try {
            Class.forName("org.postgresql.Driver");
            Connection con = DriverManager.getConnection(url, dbUser, dbPass);

            // get user id
            PreparedStatement ps1 =
                con.prepareStatement("SELECT id FROM users WHERE username=?");
            ps1.setString(1, username);
            ResultSet rs = ps1.executeQuery();

            if (rs.next()) {
                int userId = rs.getInt("id");

                PreparedStatement ps2 = con.prepareStatement(
                    "INSERT INTO contacts (user_id, name, phone, email, address, dob, notes) " +
                    "VALUES (?, ?, ?, ?, ?, ?, ?)"
                );

                ps2.setInt(1, userId);
                ps2.setString(2, name);
                ps2.setString(3, phone);
                ps2.setString(4, email);
                ps2.setString(5, address);
                ps2.setDate(6, dob.isEmpty() ? null : Date.valueOf(dob));
                ps2.setString(7, notes);

                ps2.executeUpdate();
            }

            con.close();
            response.sendRedirect("/contact_management_system/userDashboard");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("/contact_management_system/addContact.html?error=true");
        }
    }
}
