package com.jewelry.util;

import java.sql.Connection;
import java.sql.Statement;

public class DatabaseSetup {

    public static void main(String[] args) {

        try {

            Connection con = DBConnection.getConnection();

            Statement stmt = con.createStatement();

            String customerTable = 
                    "CREATE TABLE IF NOT EXISTS customers (" +
                    "customer_id INTEGER PRIMARY KEY AUTOINCREMENT," +
                    "customer_name TEXT NOT NULL," +
                    "phone_number TEXT NOT NULL," +
                    "address TEXT)";


            String orderTable =
                    "CREATE TABLE IF NOT EXISTS orders (" +
                    "order_id INTEGER PRIMARY KEY AUTOINCREMENT," +
                    "customer_id INTEGER," +
                    "item_type TEXT," +
                    "metal_type TEXT," +
                    "weight REAL," +
                    "order_date TEXT," +
                    "delivery_date TEXT," +
                    "status TEXT," +
                    "FOREIGN KEY(customer_id) REFERENCES customers(customer_id))";


            String paymentTable =
                    "CREATE TABLE IF NOT EXISTS payments (" +
                    "payment_id INTEGER PRIMARY KEY AUTOINCREMENT," +
                    "order_id INTEGER," +
                    "total_amount REAL," +
                    "advance_amount REAL," +
                    "balance_amount REAL," +
                    "payment_date TEXT," +
                    "FOREIGN KEY(order_id) REFERENCES orders(order_id))";


            stmt.execute(customerTable);
            stmt.execute(orderTable);
            stmt.execute(paymentTable);


            System.out.println("Tables Created Successfully!");

            con.close();

        } catch(Exception e) {

            e.printStackTrace();

        }
    }
}