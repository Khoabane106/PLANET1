package controller;

import util.EmailUtil;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import java.io.IOException;

@WebServlet("/testEmail")
public class TestEmailServlet extends HttpServlet {

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws IOException {

        try {

            EmailUtil.sendEmail(
                    "khotsopule0@gmail.com",
                    "TEST EMAIL",
                    "EMAIL WORKING SUCCESSFULLY"
            );

            response.getWriter().println(
                    "EMAIL SENT"
            );

        } catch (Exception e) {

            e.printStackTrace();

            response.getWriter().println(
                    "EMAIL FAILED"
            );
        }
    }
}