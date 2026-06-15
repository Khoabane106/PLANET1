package controller;

import dao.UserDAO;
import model.User;
import util.DBConnection;
import util.EmailUtil;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

@WebServlet("/approveUser")
public class ApproveUserServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        String userIdParam = request.getParameter("userId");
        String action = request.getParameter("action");

        // 1. Safe parameter validation check
        if (userIdParam == null || action == null) {
            System.out.println("Missing parameters");
            response.sendRedirect("users.jsp?error=missing");
            return;
        }

        try {
            int userId = Integer.parseInt(userIdParam);
            System.out.println("USER ID: " + userId + " | ACTION: " + action);

            // 2. Open connection using try-with-resources
            try (Connection con = DBConnection.getConnection()) {
                String status = "approve".equalsIgnoreCase(action.trim()) ? "Approved" : "Declined";

                // 3. Statement try-with-resources auto-closes database connections even on errors
                String sql = "UPDATE users SET status=? WHERE id=?";
                try (PreparedStatement ps = con.prepareStatement(sql)) {
                    ps.setString(1, status);
                    ps.setInt(2, userId);

                    int updated = ps.executeUpdate();
                    System.out.println("🔧 USERS UPDATED: " + updated);

                    if (updated == 0) {
                        System.out.println("❌ NO USER UPDATED - EXITING");
                        response.sendRedirect("users.jsp?error=notfound");
                        return;
                    }
                }

                // 4. Fetch user using requested DAO
                UserDAO dao = new UserDAO();
                User user = dao.getUserById(userId);

                if (user == null) {
                    System.out.println("❌ USER NOT FOUND IN DAO - Skipping notification step.");
                } else {
                    String email = user.getEmail();
                    System.out.println("📧 EMAIL FROM DAO: " + email);

                    if (email != null && !email.trim().isEmpty()) {
                        String subject = "Account " + status;
                        String message = "Approved".equals(status) 
                            ? "Good news! Your account has been approved. You can now log in."
                            : "Sorry, your account has been declined. Please contact support.";

                        // 5. Asynchronous Background Thread prevents page freezes
                        final String targetEmail = email.trim();
                        final String targetSubject = subject;
                        final String targetMessage = message;

                        new Thread(() -> {
                            try {
                                System.out.println("📨 ATTEMPTING ASYNC ACCOUNT EMAIL DISPATCH TO: " + targetEmail);
                                EmailUtil.sendEmail(targetEmail, targetSubject, targetMessage);
                                System.out.println("🎉 ACCOUNT EMAIL DISPATCHED SUCCESSFULLY");
                            } catch (Exception e) {
                                System.out.println("❌ CRITICAL: EmailUtil failed to send account notification!");
                                e.printStackTrace();
                            }
                        }).start();

                    } else {
                        System.out.println("⚠️ EMAIL IS EMPTY - Skipping notification step.");
                    }
                }

                // 6. Ensure UI safely redirects even if DAO data variations fail
                response.sendRedirect("users.jsp?success=1");
            }
        } catch (NumberFormatException e) {
            System.out.println("❌ INVALID FORMAT: userId parameter is not a clean integer.");
            response.sendRedirect("users.jsp?error=invalidid");
        } catch (Exception e) {
            System.out.println("❌ ERROR IN APPROVE USER SERVLET");
            e.printStackTrace();
            response.sendRedirect("users.jsp?error=1");
        }
    }
}
