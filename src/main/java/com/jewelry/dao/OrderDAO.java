package com.jewelry.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.jewelry.model.Order;
import com.jewelry.util.DBConnection;

public class OrderDAO {

    // Add a new order
    public boolean addOrder(Order order) {

        boolean status = false;

        String sql = "INSERT INTO orders "
                + "(customer_id, item_type, metal_type, weight, order_date, delivery_date, status) "
                + "VALUES (?, ?, ?, ?, ?, ?, ?)";

        try {

            Connection con = DBConnection.getConnection();

            if (con == null) {
                System.out.println("Database connection failed.");
                return false;
            }

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, order.getCustomer_id());
            ps.setString(2, order.getItem_type());
            ps.setString(3, order.getMetal_type());
            ps.setDouble(4, order.getWeight());
            ps.setString(5, order.getOrder_date());
            ps.setString(6, order.getDelivery_date());
            ps.setString(7, order.getStatus());

            int rows = ps.executeUpdate();

            System.out.println("Order rows inserted: " + rows);

            if (rows > 0) {
                status = true;
            }

            ps.close();
            con.close();

        } catch (Exception e) {

            System.out.println("Order Database Error:");
            e.printStackTrace();
        }

        return status;
    }

    // Get all orders
    public List<Order> getAllOrders() {

        List<Order> orders = new ArrayList<>();

        String sql = "SELECT order_id, customer_id, item_type, metal_type, "
                + "weight, order_date, delivery_date, status "
                + "FROM orders ORDER BY order_id DESC";

        try {

            Connection con = DBConnection.getConnection();

            if (con == null) {
                System.out.println("Database connection failed.");
                return orders;
            }

            PreparedStatement ps = con.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();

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

            rs.close();
            ps.close();
            con.close();

        } catch (Exception e) {

            System.out.println("View Orders Error:");
            e.printStackTrace();
        }

        return orders;
    }
}