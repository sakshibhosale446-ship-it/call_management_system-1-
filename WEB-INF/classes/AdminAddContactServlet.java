import java.io.IOException;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.http.*;

public class AdminAddContactServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || !"ADMIN".equals(session.getAttribute("role"))) {
            response.sendRedirect("/contact_management_system/login.html");
            return;
        }

        String userIdStr = request.getParameter("userId");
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

            int userId = Integer.parseInt(userIdStr);

            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO contacts (user_id, name, phone, email, address, dob, notes) " +
                "VALUES (?, ?, ?, ?, ?, ?, ?)"
            );

            ps.setInt(1, userId);
            ps.setString(2, name);
            ps.setString(3, phone);
            ps.setString(4, email);
            ps.setString(5, address);
            ps.setDate(6, dob.isEmpty() ? null : Date.valueOf(dob));
            ps.setString(7, notes);

            ps.executeUpdate();
            con.close();

            String username = request.getParameter("username");
            response.sendRedirect("/contact_management_system/adminViewContacts?username=" + username);

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("/contact_management_system/adminDashboard?error=true");
        }
    }
}
