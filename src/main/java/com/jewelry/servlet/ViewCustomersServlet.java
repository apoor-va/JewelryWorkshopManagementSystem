package com.jewelry.servlet;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.jewelry.dao.CustomerDAO;
import com.jewelry.model.Customer;

@WebServlet("/viewCustomers")
public class ViewCustomersServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        CustomerDAO dao = new CustomerDAO();

        List<Customer> customers = dao.getAllCustomers();

        request.setAttribute("customers", customers);

        RequestDispatcher rd =
                request.getRequestDispatcher("view-customers.jsp");

        rd.forward(request, response);
    }
}