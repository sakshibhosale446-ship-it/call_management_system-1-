import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import javax.servlet.*;
import javax.servlet.http.*;

public class SearchContactServlet extends HttpServlet {
protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doPost(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("/contact_management_system/login.html");
            return;
        }

        int userId = (int) session.getAttribute("userId");
        String keyword = request.getParameter("keyword");

        String url = "jdbc:postgresql://localhost:5432/contact_managemet";
        String dbUser = "postgres";
        String dbPass = "postgres";

        ArrayList<String[]> contacts = new ArrayList<>();

        try {
            Class.forName("org.postgresql.Driver");
            Connection con = DriverManager.getConnection(url, dbUser, dbPass);

            String sql = "SELECT * FROM contacts WHERE user_id=? AND (name LIKE ? OR phone LIKE ?)";

            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, userId);
            ps.setString(2, "%" + keyword + "%");
            ps.setString(3, "%" + keyword + "%");

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                String[] c = new String[5];
                c[0] = rs.getString("name");
                c[1] = rs.getString("phone");
                c[2] = rs.getString("email");
                c[3] = rs.getString("address");
                c[4] = rs.getString("notes");
                contacts.add(c);
            }

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        request.setAttribute("contacts", contacts);
        request.getRequestDispatcher("searchResult.jsp").forward(request, response);
    }
}
