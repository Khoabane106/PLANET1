package controller;

import util.DBConnection;
import util.EmailUtil;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

@WebServlet("/updateOrder")
public class UpdateOrderServlet extends HttpServlet {
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        String orderIdParam = request.getParameter("orderId");
        String status = request.getParameter("status");
        String estimatedTime = request.getParameter("estimatedTime");

        if (orderIdParam == null || status == null) {
            System.out.println("❌ Missing parameters");
            response.sendRedirect("order.jsp?error=missing");
            return;
        }

        try {
            int orderId = Integer.parseInt(orderIdParam);
            System.out.println("PROCESSING ORDER ID: " + orderId + " | TARGET STATUS: " + status);

            try (Connection con = DBConnection.getConnection()) {
                
                // 1. UPDATE ORDER STATUS IN DATABASE
                String sql = "UPDATE orders SET order_status=?, estimated_time=? WHERE id=?";
                try (PreparedStatement ps = con.prepareStatement(sql)) {
                    ps.setString(1, status);
                    ps.setString(2, estimatedTime);
                    ps.setInt(3, orderId);
                    
                    int updated = ps.executeUpdate();
                    if (updated == 0) {
                        System.out.println("DATABASE UPDATE FAILED: Order ID " + orderId + " not found.");
                        response.sendRedirect("order.jsp?error=notfound");
                        return;
                    } 
                    System.out.println("✅ DATABASE UPDATED SUCCESSFULLY");
                }

                // 2. FETCH USER EMAIL AND FULLNAME
                String emailSql = "SELECT u.email, u.fullname FROM orders o " +
                                  "JOIN users u ON o.user_id = u.id WHERE o.id=?";
                String email = null;
                String fullname = null;

                try (PreparedStatement emailPs = con.prepareStatement(emailSql)) {
                    emailPs.setInt(1, orderId);
                    try (ResultSet rs = emailPs.executeQuery()) {
                        if (rs.next()) {
                            email = rs.getString("email");
                            fullname = rs.getString("fullname");
                        }
                    }
                }

                // 3. VALIDATE EMAIL DATA AND DISPATCH
                if (email != null && !email.trim().isEmpty()) {
                    if (fullname == null || fullname.trim().isEmpty()) {
                        fullname = "Customer";
                    }

                    String subject = "Order Status Update: " + status;
                    String message = buildEmailMessage(status, fullname);

                    // 4. RUN IN BACKGROUND THREAD SO THE EMAIL PROCESS DOES NOT FREEZE THE USER'S BROWSER
                    final String targetEmail = email.trim();
                    final String targetSubject = subject;
                    final String targetMessage = message;
                    
                    new Thread(() -> {
                        try {
                            System.out.println("📨 ATTEMPTING ASYNC EMAIL DISPATCH TO: " + targetEmail);
                            EmailUtil.sendEmail(targetEmail, targetSubject, targetMessage);
                            System.out.println("🎉 EMAIL DISPATCHED TO CLIENT SUCCESSFULLY");
                        } catch (Exception e) {
                            System.out.println("❌ CRITICAL: EmailUtil failed to connect or send mail!");
                            e.printStackTrace();
                        }
                    }).start();

                } else {
                    System.out.println("⚠️ EMAIL ABORTED: No user email associated with Order ID: " + orderId);
                }

                // Always redirect the manager back to the UI after processing
                response.sendRedirect("order.jsp?success=1");
            }
        } catch (NumberFormatException e) {
            System.out.println("❌ INVALID FORMAT: orderId parameter is not a clean number.");
            response.sendRedirect("order.jsp?error=invalidid");
        } catch (Exception e) {
            System.out.println("❌ GENERAL SERVLET EXCEPTION THROWN");
            e.printStackTrace();
            response.sendRedirect("order.jsp?error=1");
        }
    }

    // Helper handling case-insensitivity bugs from HTML form inputs
    private String buildEmailMessage(String status, String fullname) {
        String normalizedStatus = (status != null) ? status.trim().toLowerCase() : "";
        
        switch (normalizedStatus) {
            case "preparing":
                return "Hello " + fullname + ",\n\nYour order is now being PREPARED.\nWe will notify you once it is ready.";
            case "ready":
                return "Hello " + fullname + ",\n\n🎉 Good news! Your order is READY for pickup/delivery.";
            case "unavailable":
                return "Hello " + fullname + ",\n\n❌ Unfortunately your order is unavailable.\nPlease contact support.";
            default:
                return "Hello " + fullname + ",\n\nYour order status has been updated to: " + status;
        }
    }
}