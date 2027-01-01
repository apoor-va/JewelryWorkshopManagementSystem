package com.jewelry.servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.jewelry.dao.CustomerDAO;
import com.jewelry.model.Customer;


@WebServlet("/addCustomer")
public class CustomerServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;


    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {


        String name = request.getParameter("name");
        String phone_number = request.getParameter("phone_number");
        String address = request.getParameter("address");


        Customer customer = new Customer();

        customer.setName(name);
        customer.setPhone_number(phone_number);
        customer.setAddress(address);


        CustomerDAO dao = new CustomerDAO();

        boolean result = dao.addCustomer(customer);


        if(result) {

            response.sendRedirect("success.jsp");

        } else {

            response.sendRedirect("error.jsp");

        }
    }
}