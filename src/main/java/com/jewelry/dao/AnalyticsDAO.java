package com.jewelry.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.jewelry.model.Analytics;
import com.jewelry.util.DBConnection;

public class AnalyticsDAO {

    public Analytics getAnalytics() {

        Analytics analytics = new Analytics();

        try {

            Connection con = DBConnection.getConnection();

            if (con == null) {
                System.out.println("Database connection failed.");
                return analytics;
            }

            // Total customers
            String customerSql =
                    "SELECT COUNT(*) AS total_customers FROM customers";

            PreparedStatement customerPs =
                    con.prepareStatement(customerSql);

            ResultSet customerRs =
                    customerPs.executeQuery();

            if (customerRs.next()) {
                analytics.setTotalCustomers(
                        customerRs.getInt("total_customers"));
            }

            customerRs.close();
            customerPs.close();


            // Total orders
            String orderSql =
                    "SELECT COUNT(*) AS total_orders FROM orders";

            PreparedStatement orderPs =
                    con.prepareStatement(orderSql);

            ResultSet orderRs =
                    orderPs.executeQuery();

            if (orderRs.next()) {
                analytics.setTotalOrders(
                        orderRs.getInt("total_orders"));
            }

            orderRs.close();
            orderPs.close();


            // Pending orders
            String pendingSql =
                    "SELECT COUNT(*) AS pending_orders "
                  + "FROM orders "
                  + "WHERE LOWER(status) = 'pending'";

            PreparedStatement pendingPs =
                    con.prepareStatement(pendingSql);

            ResultSet pendingRs =
                    pendingPs.executeQuery();

            if (pendingRs.next()) {
                analytics.setPendingOrders(
                        pendingRs.getInt("pending_orders"));
            }

            pendingRs.close();
            pendingPs.close();


            // Total revenue
            String revenueSql =
                    "SELECT COALESCE(SUM(total_amount), 0) AS total_revenue "
                  + "FROM payments";

            PreparedStatement revenuePs =
                    con.prepareStatement(revenueSql);

            ResultSet revenueRs =
                    revenuePs.executeQuery();

            if (revenueRs.next()) {
                analytics.setTotalRevenue(
                        revenueRs.getDouble("total_revenue"));
            }

            revenueRs.close();
            revenuePs.close();


            // Total weight
            String weightSql =
                    "SELECT COALESCE(SUM(weight), 0) AS total_weight "
                  + "FROM orders";

            PreparedStatement weightPs =
                    con.prepareStatement(weightSql);

            ResultSet weightRs =
                    weightPs.executeQuery();

            if (weightRs.next()) {
                analytics.setTotalWeight(
                        weightRs.getDouble("total_weight"));
            }

            weightRs.close();
            weightPs.close();


            // Monthly revenue
            String monthlyRevenueSql =
                    "SELECT COALESCE(SUM(total_amount), 0) AS monthly_revenue "
                  + "FROM payments "
                  + "WHERE strftime('%Y-%m', payment_date) = "
                  + "strftime('%Y-%m', 'now', 'localtime')";

            PreparedStatement monthlyRevenuePs =
                    con.prepareStatement(monthlyRevenueSql);

            ResultSet monthlyRevenueRs =
                    monthlyRevenuePs.executeQuery();

            if (monthlyRevenueRs.next()) {
                analytics.setMonthlyRevenue(
                        monthlyRevenueRs.getDouble("monthly_revenue"));
            }

            monthlyRevenueRs.close();
            monthlyRevenuePs.close();


            // Monthly weight
            String monthlyWeightSql =
                    "SELECT COALESCE(SUM(weight), 0) AS monthly_weight "
                  + "FROM orders "
                  + "WHERE strftime('%Y-%m', order_date) = "
                  + "strftime('%Y-%m', 'now', 'localtime')";

            PreparedStatement monthlyWeightPs =
                    con.prepareStatement(monthlyWeightSql);

            ResultSet monthlyWeightRs =
                    monthlyWeightPs.executeQuery();

            if (monthlyWeightRs.next()) {
                analytics.setMonthlyWeight(
                        monthlyWeightRs.getDouble("monthly_weight"));
            }

            monthlyWeightRs.close();
            monthlyWeightPs.close();


            // Yearly revenue
            String yearlyRevenueSql =
                    "SELECT COALESCE(SUM(total_amount), 0) AS yearly_revenue "
                  + "FROM payments "
                  + "WHERE strftime('%Y', payment_date) = "
                  + "strftime('%Y', 'now', 'localtime')";

            PreparedStatement yearlyRevenuePs =
                    con.prepareStatement(yearlyRevenueSql);

            ResultSet yearlyRevenueRs =
                    yearlyRevenuePs.executeQuery();

            if (yearlyRevenueRs.next()) {
                analytics.setYearlyRevenue(
                        yearlyRevenueRs.getDouble("yearly_revenue"));
            }

            yearlyRevenueRs.close();
            yearlyRevenuePs.close();


            // Yearly weight
            String yearlyWeightSql =
                    "SELECT COALESCE(SUM(weight), 0) AS yearly_weight "
                  + "FROM orders "
                  + "WHERE strftime('%Y', order_date) = "
                  + "strftime('%Y', 'now', 'localtime')";

            PreparedStatement yearlyWeightPs =
                    con.prepareStatement(yearlyWeightSql);

            ResultSet yearlyWeightRs =
                    yearlyWeightPs.executeQuery();

            if (yearlyWeightRs.next()) {
                analytics.setYearlyWeight(
                        yearlyWeightRs.getDouble("yearly_weight"));
            }

            yearlyWeightRs.close();
            yearlyWeightPs.close();


            // Top-selling item
            String topItemSql =
                    "SELECT item_type, COUNT(*) AS item_count "
                  + "FROM orders "
                  + "GROUP BY item_type "
                  + "ORDER BY item_count DESC "
                  + "LIMIT 1";

            PreparedStatement topItemPs =
                    con.prepareStatement(topItemSql);

            ResultSet topItemRs =
                    topItemPs.executeQuery();

            if (topItemRs.next()) {
                analytics.setTopItem(
                        topItemRs.getString("item_type"));

                analytics.setTopItemCount(
                        topItemRs.getInt("item_count"));
            } else {
                analytics.setTopItem("No data");
                analytics.setTopItemCount(0);
            }

            topItemRs.close();
            topItemPs.close();


            // Most-used metal
            String topMetalSql =
                    "SELECT metal_type, COUNT(*) AS metal_count "
                  + "FROM orders "
                  + "GROUP BY metal_type "
                  + "ORDER BY metal_count DESC "
                  + "LIMIT 1";

            PreparedStatement topMetalPs =
                    con.prepareStatement(topMetalSql);

            ResultSet topMetalRs =
                    topMetalPs.executeQuery();

            if (topMetalRs.next()) {
                analytics.setTopMetal(
                        topMetalRs.getString("metal_type"));

                analytics.setTopMetalCount(
                        topMetalRs.getInt("metal_count"));
            } else {
                analytics.setTopMetal("No data");
                analytics.setTopMetalCount(0);
            }

            topMetalRs.close();
            topMetalPs.close();

            con.close();

        } catch (Exception e) {

            System.out.println("Analytics Database Error:");
            e.printStackTrace();
        }

        return analytics;
    }
}