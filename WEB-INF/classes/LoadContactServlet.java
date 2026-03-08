import java.io.IOException;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.http.*;

public class LoadContactServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("/contact_management_system/login.html");
            return;
        }

        int userId = (int) session.getAttribute("userId");
        String name = request.getParameter("name");

        try {
            Class.forName("org.postgresql.Driver");
            Connection con = DriverManager.getConnection(
                "jdbc:postgresql://localhost:5432/contact_managemet",
                "postgres",
                "postgres"
            );

            String sql = "SELECT * FROM contacts WHERE user_id=? AND name=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, userId);
            ps.setString(2, name);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                request.setAttribute("id", rs.getInt("id"));
                request.setAttribute("name", rs.getString("name"));
                request.setAttribute("phone", rs.getString("phone"));
                request.setAttribute("email", rs.getString("email"));
                request.setAttribute("address", rs.getString("address"));
                request.setAttribute("notes", rs.getString("notes"));

                request.getRequestDispatcher("updateForm.jsp")
                       .forward(request, response);
            } else {
                response.getWriter().println("No contact found");
            }

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
