package com.jewelry.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.jewelry.model.Customer;
import com.jewelry.util.DBConnection;

public class CustomerDAO {

    // Add Customer
    public boolean addCustomer(Customer customer) {

        boolean status = false;

        String sql = "INSERT INTO customers(customer_name, phone_number, address) VALUES (?, ?, ?)";

        try {

            Connection con = DBConnection.getConnection();

            if (con == null) {
                System.out.println("Database connection failed.");
                return false;
            }

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, customer.getName());
            ps.setString(2, customer.getPhone_number());
            ps.setString(3, customer.getAddress());

            int rows = ps.executeUpdate();

            System.out.println("Rows inserted: " + rows);

            if (rows > 0) {
                status = true;
            }

            ps.close();
            con.close();

        } catch (Exception e) {

            System.out.println("Database Error:");
            e.printStackTrace();
        }

        return status;
    }

    // View All Customers
    public List<Customer> getAllCustomers() {

        List<Customer> customers = new ArrayList<>();

        String sql = "SELECT customer_id, customer_name, phone_number, address FROM customers ORDER BY customer_id DESC";

        try {

            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                Customer customer = new Customer();

                customer.setId(rs.getInt("customer_id"));
                customer.setName(rs.getString("customer_name"));
                customer.setPhone_number(rs.getString("phone_number"));
                customer.setAddress(rs.getString("address"));

                customers.add(customer);
            }

            rs.close();
            ps.close();
            con.close();

        } catch (Exception e) {

            System.out.println("View Customers Error:");
            e.printStackTrace();
        }

        return customers;
    }

}