package controller;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import java.io.IOException;

@WebServlet("/adminLogin")

public class AdminLoginServlet
        extends HttpServlet {

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String username =
                request.getParameter(
                        "username"
                );

        String password =
                request.getParameter(
                        "password"
                );

        if(username.equals("admin")
                &&
                password.equals("planet123")){

            HttpSession session =
                    request.getSession();

            session.setAttribute(
                    "admin",
                    username
            );

            response.sendRedirect(
                    "admin.jsp"
            );

        } else {

            response.sendRedirect(
                    "adminLogin.jsp?error=1"
            );
        }
    }
}