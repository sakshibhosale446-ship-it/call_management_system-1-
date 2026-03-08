import java.io.IOException;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.http.*;

public class DeleteContactServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("/contact_management_system/login.html");
            return;
        }

        int userId = (int) session.getAttribute("userId");
        String name = request.getParameter("name");

        int rows = 0;

        try {
            Class.forName("org.postgresql.Driver");
            Connection con = DriverManager.getConnection(
                "jdbc:postgresql://localhost:5432/contact_managemet",
                "postgres",
                "postgres"
            );

            String sql =
                "DELETE FROM contacts WHERE user_id=? AND name=?";

            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, userId);
            ps.setString(2, name);

            rows = ps.executeUpdate();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        request.setAttribute("rows", rows);
        request.getRequestDispatcher("deleteResult.jsp")
               .forward(request, response);
    }
}
