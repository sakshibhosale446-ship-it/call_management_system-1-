import java.io.*;
import java.sql.*;
import java.util.*;
import javax.servlet.*;
import javax.servlet.http.*;

public class ViewContactServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("/contact_management_system/login.html");
            return;
        }

        int userId = (int) session.getAttribute("userId");

        List<String[]> contacts = new ArrayList<>();

        try {
            Class.forName("org.postgresql.Driver");
            Connection con = DriverManager.getConnection(
                "jdbc:postgresql://localhost:5432/contact_managemet",
                "postgres",
                "postgres"
            );

            PreparedStatement ps = con.prepareStatement(
                "SELECT name, phone, email, address, dob, notes FROM contacts WHERE user_id=?"
            );

            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                contacts.add(new String[] {
                    rs.getString("name"),
                    rs.getString("phone"),
                    rs.getString("email"),
                    rs.getString("address"),
                    rs.getString("dob"),
                    rs.getString("notes")
                });
            }

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        request.setAttribute("contacts", contacts);
        RequestDispatcher rd = request.getRequestDispatcher("viewContacts.jsp");
        rd.forward(request, response);
    }
}
