package controller;

import dao.UserDAO;
import model.User;
import util.DBConnection;

import org.mindrot.jbcrypt.BCrypt;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        HttpSession session = request.getSession();

        try {

            Connection con = DBConnection.getConnection();

            /* =========================
               ADMIN LOGIN (PLAIN TEXT)
               ========================= */

            String adminSql = "SELECT * FROM admin WHERE email=?";
            PreparedStatement adminPs = con.prepareStatement(adminSql);
            adminPs.setString(1, email);

            ResultSet adminRs = adminPs.executeQuery();

            if (adminRs.next()) {

                String dbPassword = adminRs.getString("password"); 
                // IMPORTANT: NOT password_hash

                if (password.equals(dbPassword)) {

                    session.setAttribute("role", "admin");
                    session.setAttribute("adminId", adminRs.getInt("id"));

                    response.sendRedirect("admin.jsp"); // admin page
                    return;
                }
            }

            adminRs.close();
            adminPs.close();

            /* =========================
               USER LOGIN (BCrypt)
               ========================= */

            UserDAO dao = new UserDAO();
            User user = dao.getUserByEmail(email);

            if (user != null) {

                String userHash = user.getPasswordHash();

                if (BCrypt.checkpw(password, userHash)) {

                    session.setAttribute("role", "user");
                    session.setAttribute("user", user);
                    session.setAttribute("userId", user.getId());

                    response.sendRedirect("products");
                    return;
                }
            }

            /* =========================
               LOGIN FAILED
               ========================= */

            response.sendRedirect("login.jsp?error=1");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("login.jsp?error=1");
        }
    }
}