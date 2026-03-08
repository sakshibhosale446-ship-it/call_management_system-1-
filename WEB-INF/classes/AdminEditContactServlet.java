import java.io.IOException;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.http.*;

public class AdminEditContactServlet extends HttpServlet {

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

            PreparedStatement ps = con.prepareStatement(
                "SELECT id, name, phone, email, address, dob, notes FROM contacts WHERE id=?"
            );
            ps.setInt(1, Integer.parseInt(contactId));
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                request.setAttribute("id", rs.getInt("id"));
                request.setAttribute("name", rs.getString("name"));
                request.setAttribute("phone", rs.getString("phone"));
                request.setAttribute("email", rs.getString("email"));
                request.setAttribute("address", rs.getString("address"));
                request.setAttribute("dob", rs.getString("dob"));
                request.setAttribute("notes", rs.getString("notes"));
                request.setAttribute("username", username);

                RequestDispatcher rd = request.getRequestDispatcher("adminEditForm.jsp");
                rd.forward(request, response);
            }

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("/contact_management_system/adminDashboard");
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || !"ADMIN".equals(session.getAttribute("role"))) {
            response.sendRedirect("/contact_management_system/login.html");
            return;
        }

        int id = Integer.parseInt(request.getParameter("id"));
        String name = request.getParameter("name");
        String phone = request.getParameter("phone");
        String email = request.getParameter("email");
        String address = request.getParameter("address");
        String notes = request.getParameter("notes");
        String username = request.getParameter("username");

        String url = "jdbc:postgresql://localhost:5432/contact_managemet";
        String dbUser = "postgres";
        String dbPass = "postgres";

        try {
            Class.forName("org.postgresql.Driver");
            Connection con = DriverManager.getConnection(url, dbUser, dbPass);

            PreparedStatement ps = con.prepareStatement(
                "UPDATE contacts SET name=?, phone=?, email=?, address=?, notes=? WHERE id=?"
            );

            ps.setString(1, name);
            ps.setString(2, phone);
            ps.setString(3, email);
            ps.setString(4, address);
            ps.setString(5, notes);
            ps.setInt(6, id);

            ps.executeUpdate();
            con.close();

            response.sendRedirect("/contact_management_system/adminViewContacts?username=" + username);

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
