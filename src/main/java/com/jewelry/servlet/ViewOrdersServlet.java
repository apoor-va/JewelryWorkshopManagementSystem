package com.jewelry.servlet;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.jewelry.dao.OrderDAO;
import com.jewelry.model.Order;

@WebServlet("/viewOrders")
public class ViewOrdersServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        OrderDAO dao = new OrderDAO();

        List<Order> orders = dao.getAllOrders();

        request.setAttribute("orders", orders);

        RequestDispatcher dispatcher =
                request.getRequestDispatcher("view-orders.jsp");

        dispatcher.forward(request, response);
    }
}