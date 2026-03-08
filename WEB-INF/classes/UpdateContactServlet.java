import java.io.IOException;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.http.*;

public class UpdateContactServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));
        String name = request.getParameter("name");
        String phone = request.getParameter("phone");
        String email = request.getParameter("email");
        String address = request.getParameter("address");
        String notes = request.getParameter("notes");

        try {
            Class.forName("org.postgresql.Driver");
            Connection con = DriverManager.getConnection(
                "jdbc:postgresql://localhost:5432/contact_managemet",
                "postgres",
                "postgres"
            );

            String sql = "UPDATE contacts SET name=?, phone=?, email=?, address=?, notes=? WHERE id=?";
            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, name);
            ps.setString(2, phone);
            ps.setString(3, email);
            ps.setString(4, address);
            ps.setString(5, notes);
            ps.setInt(6, id);

            ps.executeUpdate();
            con.close();

            response.sendRedirect("/contact_management_system/viewContacts");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
