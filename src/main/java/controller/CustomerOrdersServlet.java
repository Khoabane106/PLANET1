package controller;

import dao.OrderDAO;
import model.Order;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/myOrders")
public class CustomerOrdersServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        Integer userId =
                (Integer) session.getAttribute("userId");

        System.out.println("USER ID = " + userId);

        if (userId == null) {

            response.sendRedirect("login.jsp");
            return;
        }

        OrderDAO dao = new OrderDAO();

        List<Order> orders =
                dao.getOrdersByUserId(userId);

        System.out.println("ORDERS SIZE = " + orders.size());

        request.setAttribute("orders", orders);

        request.getRequestDispatcher("orders.jsp")
                .forward(request, response);
    }
}