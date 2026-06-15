package dao;

import model.Product;
import util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import java.util.ArrayList;
import java.util.List;

public class ProductDAO {

    public List<Product> getAllProducts(){

        List<Product> products =
                new ArrayList<>();

        try {

            Connection con =
                    DBConnection.getConnection();

            String sql =
                    "SELECT * FROM products";

            PreparedStatement ps =
                    con.prepareStatement(sql);

            ResultSet rs =
                    ps.executeQuery();

            while(rs.next()){

                Product p =
                        new Product();

                p.setId(
                        rs.getInt("id")
                );

                p.setName(
                        rs.getString("name")
                );

                p.setDescription(
                        rs.getString("description")
                );

                p.setSize(
                        rs.getString("size")
                );

                p.setPrice(
                        rs.getDouble("price")
                );

                p.setQuantity(
                        rs.getInt("quantity")
                );

                p.setImage(
                        rs.getString("image")
                );

                products.add(p);
            }

            rs.close();
            ps.close();
            con.close();

        } catch(Exception e){

            e.printStackTrace();
        }

        return products;
    }
}