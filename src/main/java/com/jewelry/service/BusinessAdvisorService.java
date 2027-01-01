package com.jewelry.service;

import java.util.ArrayList;
import java.util.List;

import com.jewelry.model.Analytics;

public class BusinessAdvisorService {

    public List<String> generateInsights(Analytics analytics) {

        List<String> insights = new ArrayList<>();

        if (analytics == null) {
            insights.add("Analytics data is not available.");
            return insights;
        }

        // Top-selling product recommendation
        if (analytics.getTopItemCount() > 0) {

            insights.add(
                analytics.getTopItem()
                + " is the top-selling product with "
                + analytics.getTopItemCount()
                + " order(s). Maintain more designs and stock for this item."
            );

        } else {

            insights.add(
                "There is not enough order data to identify the top-selling product."
            );
        }

        // Metal inventory recommendation
        if (analytics.getTopMetalCount() > 0) {

            insights.add(
                analytics.getTopMetal()
                + " is the most-used metal. Monitor its stock regularly to avoid shortages."
            );
        }

        // Pending orders recommendation
        if (analytics.getPendingOrders() >= 5) {

            insights.add(
                "There are "
                + analytics.getPendingOrders()
                + " pending orders. Prioritize production and delivery scheduling."
            );

        } else if (analytics.getPendingOrders() > 0) {

            insights.add(
                "There are "
                + analytics.getPendingOrders()
                + " pending order(s). The workload is currently manageable."
            );

        } else {

            insights.add(
                "There are no pending orders. Workshop operations are up to date."
            );
        }

        // Monthly revenue recommendation
        if (analytics.getMonthlyRevenue() == 0) {

            insights.add(
                "No revenue is recorded for this month. Check whether payment entries are updated."
            );

        } else if (analytics.getMonthlyRevenue()
                < analytics.getYearlyRevenue() * 0.05) {

            insights.add(
                "This month's revenue is relatively low compared with the yearly total. "
                + "Consider promotional offers or customer follow-ups."
            );

        } else {

            insights.add(
                "This month's revenue is active. Continue monitoring sales and customer demand."
            );
        }

        // Monthly weight recommendation
        if (analytics.getMonthlyWeight() > 100) {

            insights.add(
                "More than 100 grams were sold this month. Ensure sufficient metal inventory "
                + "for upcoming orders."
            );

        } else if (analytics.getMonthlyWeight() > 0) {

            insights.add(
                "Monthly weight sales are moderate. Track demand before purchasing additional stock."
            );
        }

        // Customer growth suggestion
        if (analytics.getTotalCustomers() < 10) {

            insights.add(
                "The customer base is still small. Consider referral offers or local promotions."
            );

        } else {

            insights.add(
                "The customer base is growing. Focus on repeat customers and timely service."
            );
        }

        return insights;
    }
}