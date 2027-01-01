package com.jewelry.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.jewelry.model.Payment;
import com.jewelry.util.DBConnection;

public class PaymentDAO {

    // Add Payment
    public boolean addPayment(Payment payment) {

        boolean status = false;

        String sql = "INSERT INTO payments(order_id,total_amount,advance_amount,balance_amount,payment_date) VALUES(?,?,?,?,?)";

        try {

            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, payment.getOrder_id());
            ps.setDouble(2, payment.getTotal_amount());
            ps.setDouble(3, payment.getAdvance_amount());
            ps.setDouble(4, payment.getBalance_amount());
            ps.setString(5, payment.getPayment_date());

            int rows = ps.executeUpdate();

            if(rows > 0){
                status = true;
            }

            ps.close();
            con.close();

        } catch(Exception e){

            e.printStackTrace();

        }

        return status;
    }

    // View All Payments
    public List<Payment> getAllPayments(){

        List<Payment> payments = new ArrayList<>();

        String sql = "SELECT * FROM payments ORDER BY payment_id DESC";

        try{

            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();

            while(rs.next()){

                Payment payment = new Payment();

                payment.setPayment_id(rs.getInt("payment_id"));
                payment.setOrder_id(rs.getInt("order_id"));
                payment.setTotal_amount(rs.getDouble("total_amount"));
                payment.setAdvance_amount(rs.getDouble("advance_amount"));
                payment.setBalance_amount(rs.getDouble("balance_amount"));
                payment.setPayment_date(rs.getString("payment_date"));

                payments.add(payment);

            }

            rs.close();
            ps.close();
            con.close();

        }catch(Exception e){

            e.printStackTrace();

        }

        return payments;

    }

}