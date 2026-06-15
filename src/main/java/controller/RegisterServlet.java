package controller;

import util.DBConnection;
import util.CloudinaryConfig;
import util.EmailUtil;

import com.cloudinary.Cloudinary;
import org.mindrot.jbcrypt.BCrypt;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import java.io.*;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.StandardCopyOption;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.util.Map;

@WebServlet("/register")
@MultipartConfig
public class RegisterServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {

            String fullname = request.getParameter("fullname");
            String phone = request.getParameter("phone");
            String email = request.getParameter("email");
            String location = request.getParameter("location");
            String password = request.getParameter("password");

            Part imagePart = request.getPart("image");

            // 1. Convert uploaded file to temp file
            File tempFile = File.createTempFile(
                    "upload_",
                    imagePart.getSubmittedFileName()
            );

            try (InputStream input = imagePart.getInputStream()) {
                Files.copy(
                        input,
                        tempFile.toPath(),
                        StandardCopyOption.REPLACE_EXISTING
                );
            }

            // 2. Upload to Cloudinary
            Cloudinary cloudinary =
                    CloudinaryConfig.getCloudinary();

            Map uploadResult =
                    cloudinary.uploader().upload(
                            tempFile,
                            com.cloudinary.utils.ObjectUtils.emptyMap()
                    );

            String imageUrl =
                    (String) uploadResult.get("secure_url");

            // delete temp file
            tempFile.delete();

            // 3. Hash password
            String hashedPassword =
                    BCrypt.hashpw(password, BCrypt.gensalt());

            // 4. Save user to DB
            Connection con =
                    DBConnection.getConnection();

            String sql =
                    "INSERT INTO users " +
                    "(fullname, phone, email, location, Image, password_hash, status) " +
                    "VALUES (?, ?, ?, ?, ?, ?, ?)";

            PreparedStatement ps =
                    con.prepareStatement(sql);

            ps.setString(1, fullname);
            ps.setString(2, phone);
            ps.setString(3, email);
            ps.setString(4, location);
            ps.setString(5, imageUrl);
            ps.setString(6, hashedPassword);
            ps.setString(7, "Pending");

            int result =
                    ps.executeUpdate();

            ps.close();
            con.close();

            // 5. EMAIL TO ADMIN (IMPORTANT PART)
            if (result > 0) {

                EmailUtil.sendEmail(
                        "khotsopule0@gmail.com",
                        "New User Registration",
                        "User: " + fullname +
                        "\nEmail: " + email +
                        "\nNeeds account approval."
                );

                System.out.println("ADMIN EMAIL SENT");

                response.sendRedirect("pending.jsp");

            } else {

                response.sendRedirect("register.jsp?error=1");
            }

        } catch (Exception e) {

            e.printStackTrace();
            response.sendRedirect("register.jsp?error=2");
        }
    }
}

