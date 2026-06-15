package dao;

import model.Order;
import util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import java.util.ArrayList;
import java.util.List;

public class OrderDAO {

    public List<Order> getOrdersByUserId(int userId) {

        List<Order> orders =
                new ArrayList<>();

        try {

            Connection con =
                    DBConnection.getConnection();

            String sql =
                    "SELECT * FROM orders "
                    + "WHERE user_id=? "
                    + "ORDER BY id DESC";

            PreparedStatement ps =
                    con.prepareStatement(sql);

            ps.setInt(1, userId);

            ResultSet rs =
                    ps.executeQuery();

            while (rs.next()) {

                Order order =
                        new Order();

                order.setId(
                        rs.getInt("id")
                );

                order.setTotal(
                        rs.getDouble("total")
                );

                order.setOrderStatus(
                        rs.getString(
                                "order_status"
                        )
                );

                order.setEstimatedTime(
                        rs.getString(
                                "estimated_time"
                        )
                );

                order.setCreatedAt(
                        rs.getTimestamp(
                                "created_at"
                        )
                );

                orders.add(order);
            }

            rs.close();
            ps.close();
            con.close();

        } catch (Exception e) {

            e.printStackTrace();
        }

        return orders;
    }
}