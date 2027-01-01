package com.jewelry.servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.jewelry.dao.OrderDAO;
import com.jewelry.model.Order;

@WebServlet("/addOrder")
public class OrderServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        try {

            int customer_id =
                    Integer.parseInt(request.getParameter("customer_id"));

            String item_type =
                    request.getParameter("item_type");

            String metal_type =
                    request.getParameter("metal_type");

            double weight =
                    Double.parseDouble(request.getParameter("weight"));

            String order_date =
                    request.getParameter("order_date");

            String delivery_date =
                    request.getParameter("delivery_date");

            String status =
                    request.getParameter("status");

            Order order = new Order();

            order.setCustomer_id(customer_id);
            order.setItem_type(item_type);
            order.setMetal_type(metal_type);
            order.setWeight(weight);
            order.setOrder_date(order_date);
            order.setDelivery_date(delivery_date);
            order.setStatus(status);

            OrderDAO dao = new OrderDAO();

            boolean result = dao.addOrder(order);

            if (result) {
                response.sendRedirect("order-success.jsp");
            } else {
                response.sendRedirect("order-error.jsp");
            }

        } catch (NumberFormatException e) {

            e.printStackTrace();
            response.sendRedirect("order-error.jsp");

        }
    }
}
