package controller;

import util.DBConnection;
import util.EmailUtil;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import java.util.List;

import model.CartItem;

@WebServlet("/myOrder")

public class OrderServlet extends HttpServlet {

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws IOException {

        HttpSession session =
                request.getSession();

        Integer userId =
                (Integer) session.getAttribute("userId");

        if (userId == null) {

            response.sendRedirect("login.jsp");
            return;
        }

        List<CartItem> cart =
                (List<CartItem>)
                        session.getAttribute("cart");

        if (cart == null || cart.isEmpty()) {

            response.sendRedirect(
                    "cart.jsp?empty=1"
            );

            return;
        }

        String orderType =
                request.getParameter(
                        "orderType"
                );

        double total = 0;

        for (CartItem item : cart) {

            total +=
                    item.getPrice()
                    * item.getQuantity();
        }

        try {

            Connection con =
                    DBConnection.getConnection();

            // GET USER EMAIL
            String userEmail = "";

            PreparedStatement emailPs =
                    con.prepareStatement(
                            "SELECT email FROM users WHERE id=?"
                    );

            emailPs.setInt(1, userId);

            ResultSet rs =
                    emailPs.executeQuery();

            if (rs.next()) {

                userEmail =
                        rs.getString("email");
            }

            // SAVE ORDER
            String sql =
                    "INSERT INTO orders "
                    + "(user_id, total, order_status, pickup_delivery) "
                    + "VALUES (?, ?, ?, ?)";

            PreparedStatement ps =
                    con.prepareStatement(sql);

            ps.setInt(1, userId);

            ps.setDouble(2, total);

            ps.setString(3, "Pending");

            ps.setString(4, orderType);

            ps.executeUpdate();

            // SEND EMAIL TO CUSTOMER
            EmailUtil.sendEmail(
                    userEmail,
                    "Order Received",
                    "Your order was placed successfully."
            );

            // SEND EMAIL TO ADMIN
            EmailUtil.sendEmail(
                    "khotsopule0@gmail.com",
                    "New Order",
                    "A new order has been placed."
            );

            ps.close();
            con.close();

            // CLEAR CART
            session.removeAttribute("cart");

            // REDIRECT
            response.sendRedirect(
                    "myOrders.jsp"
            );

        } catch (Exception e) {

            e.printStackTrace();

            response.sendRedirect(
                    "cart.jsp?error=1"
            );
        }
    }
}