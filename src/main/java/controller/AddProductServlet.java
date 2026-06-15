package controller;

import util.DBConnection;
import util.CloudinaryConfig;

import com.cloudinary.Cloudinary;
import com.cloudinary.utils.ObjectUtils;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import java.io.File;
import java.io.IOException;

import java.nio.file.Paths;

import java.sql.Connection;
import java.sql.PreparedStatement;

import java.util.Map;

@WebServlet("/addProduct")
@MultipartConfig

public class AddProductServlet
        extends HttpServlet {

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String name =
                request.getParameter("name");

        String description =
                request.getParameter("description");

        String size =
                request.getParameter("size");

        double price =
                Double.parseDouble(
                        request.getParameter("price")
                );

        int quantity =
                Integer.parseInt(
                        request.getParameter("quantity")
                );

        Part imagePart =
                request.getPart("image");

        String fileName =
                Paths.get(
                        imagePart.getSubmittedFileName()
                ).getFileName().toString();

        /* TEMP FILE */

        File tempFile =
                File.createTempFile(
                        "upload",
                        fileName
                );

        imagePart.write(
                tempFile.getAbsolutePath()
        );

        try {

            /* =========================
               CLOUDINARY UPLOAD
               ========================= */

            Cloudinary cloudinary =
                    CloudinaryConfig
                    .getCloudinary();

            Map uploadResult =
                    cloudinary.uploader().upload(
                            tempFile,
                            ObjectUtils.emptyMap()
                    );

            String imageUrl =
                    uploadResult
                    .get("secure_url")
                    .toString();

            /* =========================
               SAVE TO DATABASE
               ========================= */

            Connection con =
                    DBConnection.getConnection();

            String sql =
                    "INSERT INTO products "
                    + "(name,description,size,"
                    + "price,quantity,image) "
                    + "VALUES (?,?,?,?,?,?)";

            PreparedStatement ps =
                    con.prepareStatement(sql);

            ps.setString(1, name);
            ps.setString(2, description);
            ps.setString(3, size);
            ps.setDouble(4, price);
            ps.setInt(5, quantity);

            /* SAVE CLOUDINARY URL */

            ps.setString(6, imageUrl);

            ps.executeUpdate();

            ps.close();
            con.close();

            response.sendRedirect(
                    "Product.jsp"
            );

        } catch(Exception e){

            e.printStackTrace();
        }
    }
}