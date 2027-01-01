package com.jewelry.servlet;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import javax.servlet.RequestDispatcher;

import com.jewelry.dao.PaymentDAO;
import com.jewelry.model.Payment;

@WebServlet("/viewPayments")
public class ViewPaymentsServlet extends HttpServlet{

    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException,IOException{

        PaymentDAO dao = new PaymentDAO();

        List<Payment> payments = dao.getAllPayments();

        request.setAttribute("payments", payments);

        RequestDispatcher rd =
                request.getRequestDispatcher("view-payments.jsp");

        rd.forward(request,response);

    }

}