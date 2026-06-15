package controller;

import model.CartItem;

import util.DBConnection;
import util.EmailUtil;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import java.io.IOException;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import java.util.List;

@WebServlet("/placeOrder")

public class PlaceOrderServlet extends HttpServlet {

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws IOException {

        HttpSession session =
                request.getSession();

        List<CartItem> cart =
                (List<CartItem>)
                        session.getAttribute("cart");

        if (cart == null || cart.isEmpty()) {

            response.sendRedirect("cart.jsp");
            return;
        }

        String pickupDelivery =
                request.getParameter("orderType");

        Integer userId =
                (Integer)
                        session.getAttribute("userId");

        if (userId == null) {

            System.out.println(
                    "USER NOT LOGGED IN"
            );

            response.sendRedirect("login.jsp");

            return;
        }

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

            // INSERT ORDER
            String sql =
                    "INSERT INTO orders "
                    + "(user_id, total, order_status, pickup_delivery, estimated_time) "
                    + "VALUES (?, ?, ?, ?, ?)";

            PreparedStatement ps =
                    con.prepareStatement(sql);

            ps.setInt(1, userId);

            ps.setDouble(2, total);

            ps.setString(3, "Pending");

            ps.setString(4, pickupDelivery);

            ps.setString(5, "30-60 mins");

            int rows =
                    ps.executeUpdate();

            System.out.println(
                    "ROWS INSERTED: " + rows
            );

            // SEND EMAIL TO CUSTOMER
            EmailUtil.sendEmail(
                    userEmail,
                    "Order Received",
                    "Your order has been placed successfully."
            );

            // SEND EMAIL TO ADMIN
            EmailUtil.sendEmail(
                    "khotsopule0@gmail.com",
                    "New Order",
                    "A customer has placed a new order."
            );

            ps.close();
            con.close();

        } catch (Exception e) {

            System.out.println(
                    "ORDER INSERT FAILED"
            );

            e.printStackTrace();
        }

        // CLEAR CART
        session.removeAttribute("cart");

        response.sendRedirect(
                "orderSuccess.jsp"
        );
    }
}