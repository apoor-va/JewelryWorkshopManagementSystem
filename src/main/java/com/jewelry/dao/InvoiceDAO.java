package com.jewelry.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.jewelry.model.Invoice;
import com.jewelry.util.DBConnection;

public class InvoiceDAO {

    public Invoice getInvoiceByPaymentId(int paymentId) {

        Invoice invoice = null;

        String sql =
                "SELECT "
              + "p.payment_id, p.order_id, "
              + "p.total_amount, p.advance_amount, "
              + "p.balance_amount, p.payment_date, "
              + "o.customer_id, o.item_type, o.metal_type, "
              + "o.weight, o.order_date, o.delivery_date, o.status, "
              + "c.customer_name, c.phone_number, c.address "
              + "FROM payments p "
              + "INNER JOIN orders o ON p.order_id = o.order_id "
              + "INNER JOIN customers c ON o.customer_id = c.customer_id "
              + "WHERE p.payment_id = ?";

        try {

            Connection con = DBConnection.getConnection();

            if (con == null) {
                System.out.println("Database connection failed.");
                return null;
            }

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, paymentId);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                invoice = new Invoice();

                invoice.setPaymentId(
                        rs.getInt("payment_id"));

                invoice.setOrderId(
                        rs.getInt("order_id"));

                invoice.setCustomerId(
                        rs.getInt("customer_id"));

                invoice.setCustomerName(
                        rs.getString("customer_name"));

                invoice.setPhoneNumber(
                        rs.getString("phone_number"));

                invoice.setAddress(
                        rs.getString("address"));

                invoice.setItemType(
                        rs.getString("item_type"));

                invoice.setMetalType(
                        rs.getString("metal_type"));

                invoice.setWeight(
                        rs.getDouble("weight"));

                invoice.setOrderDate(
                        rs.getString("order_date"));

                invoice.setDeliveryDate(
                        rs.getString("delivery_date"));

                invoice.setOrderStatus(
                        rs.getString("status"));

                invoice.setTotalAmount(
                        rs.getDouble("total_amount"));

                invoice.setAdvanceAmount(
                        rs.getDouble("advance_amount"));

                invoice.setBalanceAmount(
                        rs.getDouble("balance_amount"));

                invoice.setPaymentDate(
                        rs.getString("payment_date"));
            }

            rs.close();
            ps.close();
            con.close();

        } catch (Exception e) {

            System.out.println("Invoice Database Error:");
            e.printStackTrace();
        }

        return invoice;
    }
}
