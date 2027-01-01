package com.jewelry.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.jewelry.model.Customer;
import com.jewelry.model.Order;
import com.jewelry.model.Payment;
import com.jewelry.util.DBConnection;

public class SearchDAO {

    public Customer getCustomerById(int customerId) {

        Customer customer = null;

        String sql = "SELECT customer_id, customer_name, phone_number, address "
                   + "FROM customers WHERE customer_id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, customerId);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {

                    customer = new Customer();

                    customer.setId(rs.getInt("customer_id"));
                    customer.setName(rs.getString("customer_name"));
                    customer.setPhone_number(rs.getString("phone_number"));
                    customer.setAddress(rs.getString("address"));
                }
            }

        } catch (Exception e) {
            System.out.println("Customer Search Error:");
            e.printStackTrace();
        }

        return customer;
    }

    public List<Order> getOrdersByCustomerId(int customerId) {

        List<Order> orders = new ArrayList<>();

        String sql = "SELECT order_id, customer_id, item_type, metal_type, "
                   + "weight, order_date, delivery_date, status "
                   + "FROM orders WHERE customer_id = ? "
                   + "ORDER BY order_id DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, customerId);

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    Order order = new Order();

                    order.setOrder_id(rs.getInt("order_id"));
                    order.setCustomer_id(rs.getInt("customer_id"));
                    order.setItem_type(rs.getString("item_type"));
                    order.setMetal_type(rs.getString("metal_type"));
                    order.setWeight(rs.getDouble("weight"));
                    order.setOrder_date(rs.getString("order_date"));
                    order.setDelivery_date(rs.getString("delivery_date"));
                    order.setStatus(rs.getString("status"));

                    orders.add(order);
                }
            }

        } catch (Exception e) {
            System.out.println("Order Search Error:");
            e.printStackTrace();
        }

        return orders;
    }

    public List<Payment> getPaymentsByCustomerId(int customerId) {

        List<Payment> payments = new ArrayList<>();

        String sql = "SELECT p.payment_id, p.order_id, p.total_amount, "
                   + "p.advance_amount, p.balance_amount, p.payment_date "
                   + "FROM payments p "
                   + "INNER JOIN orders o ON p.order_id = o.order_id "
                   + "WHERE o.customer_id = ? "
                   + "ORDER BY p.payment_id DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, customerId);

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    Payment payment = new Payment();

                    payment.setPayment_id(rs.getInt("payment_id"));
                    payment.setOrder_id(rs.getInt("order_id"));
                    payment.setTotal_amount(rs.getDouble("total_amount"));
                    payment.setAdvance_amount(rs.getDouble("advance_amount"));
                    payment.setBalance_amount(rs.getDouble("balance_amount"));
                    payment.setPayment_date(rs.getString("payment_date"));

                    payments.add(payment);
                }
            }

        } catch (Exception e) {
            System.out.println("Payment Search Error:");
            e.printStackTrace();
        }

        return payments;
    }
}
