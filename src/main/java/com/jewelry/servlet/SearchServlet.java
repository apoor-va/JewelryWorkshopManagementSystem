package com.jewelry.servlet;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.jewelry.dao.SearchDAO;
import com.jewelry.model.Customer;
import com.jewelry.model.Order;
import com.jewelry.model.Payment;

@WebServlet("/searchCustomer")
public class SearchServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        try {

            String customerIdValue =
                    request.getParameter("customer_id");

            if (customerIdValue == null ||
                customerIdValue.trim().isEmpty()) {

                request.setAttribute(
                        "errorMessage",
                        "Please enter a customer ID.");

                RequestDispatcher dispatcher =
                        request.getRequestDispatcher("search.jsp");

                dispatcher.forward(request, response);
                return;
            }

            int customerId =
                    Integer.parseInt(customerIdValue);

            SearchDAO dao = new SearchDAO();

            Customer customer =
                    dao.getCustomerById(customerId);

            if (customer == null) {

                request.setAttribute(
                        "errorMessage",
                        "No customer found with ID " + customerId);

                RequestDispatcher dispatcher =
                        request.getRequestDispatcher("search.jsp");

                dispatcher.forward(request, response);
                return;
            }

            List<Order> orders =
                    dao.getOrdersByCustomerId(customerId);

            List<Payment> payments =
                    dao.getPaymentsByCustomerId(customerId);

            request.setAttribute("customer", customer);
            request.setAttribute("orders", orders);
            request.setAttribute("payments", payments);

            RequestDispatcher dispatcher =
                    request.getRequestDispatcher("search-result.jsp");

            dispatcher.forward(request, response);

        } catch (NumberFormatException e) {

            request.setAttribute(
                    "errorMessage",
                    "Customer ID must be a valid number.");

            request.getRequestDispatcher("search.jsp")
                   .forward(request, response);

        } catch (Exception e) {

            e.printStackTrace();
            response.sendRedirect("error.jsp");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        doGet(request, response);
    }
}
