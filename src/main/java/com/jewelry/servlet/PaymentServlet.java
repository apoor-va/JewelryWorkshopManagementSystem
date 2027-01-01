package com.jewelry.servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.jewelry.dao.PaymentDAO;
import com.jewelry.model.Payment;

@WebServlet("/addPayment")
public class PaymentServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        try {

            int orderId = Integer.parseInt(
                    request.getParameter("order_id"));

            double totalAmount = Double.parseDouble(
                    request.getParameter("total_amount"));

            double advanceAmount = Double.parseDouble(
                    request.getParameter("advance_amount"));

            String paymentDate =
                    request.getParameter("payment_date");

            double balanceAmount = totalAmount - advanceAmount;

            Payment payment = new Payment();

            payment.setOrder_id(orderId);
            payment.setTotal_amount(totalAmount);
            payment.setAdvance_amount(advanceAmount);
            payment.setBalance_amount(balanceAmount);
            payment.setPayment_date(paymentDate);

            PaymentDAO dao = new PaymentDAO();

            boolean result = dao.addPayment(payment);

            if (result) {
                response.sendRedirect("payment-success.jsp");
            } else {
                response.sendRedirect("error.jsp");
            }

        } catch (Exception e) {

            e.printStackTrace();
            response.sendRedirect("error.jsp");
        }
    }
}