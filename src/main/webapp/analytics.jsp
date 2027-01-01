<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="com.jewelry.model.Analytics" %>

<%
    Analytics analytics =
            (Analytics) request.getAttribute("analytics");

    List<String> insights =
            (List<String>) request.getAttribute("insights");

    if (analytics == null) {
        response.sendRedirect("error.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>Sales Analytics and Business Advisor</title>

<link rel="stylesheet" href="css/style.css">

<style>

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: "Segoe UI", Arial, sans-serif;
}

body {
    background: #f4f6f9;
    min-height: 100vh;
}

.analytics-header {
    background: #1b263b;
    color: white;
    padding: 22px 40px;

    display: flex;
    justify-content: space-between;
    align-items: center;
}

.analytics-header h1 {
    font-size: 25px;
}

.analytics-header a {
    text-decoration: none;
    background: #d4af37;
    color: white;

    padding: 10px 18px;
    border-radius: 6px;
    font-weight: bold;
}

.analytics-header a:hover {
    background: #b8860b;
}

.analytics-container {
    width: 92%;
    max-width: 1200px;
    margin: 40px auto;
}

.page-title {
    text-align: center;
    margin-bottom: 35px;
}

.page-title h2 {
    color: #1b263b;
    font-size: 30px;
    margin-bottom: 8px;
}

.page-title p {
    color: #666;
    line-height: 1.6;
}

.analytics-grid {
    display: grid;
    grid-template-columns: repeat(4, 1fr);
    gap: 22px;
}

.analytics-card {
    background: white;
    padding: 25px;
    border-radius: 12px;

    border-top: 5px solid #d4af37;

    box-shadow: 0 5px 18px rgba(0,0,0,0.12);
    transition: 0.3s;
}

.analytics-card:hover {
    transform: translateY(-4px);
    box-shadow: 0 8px 23px rgba(0,0,0,0.16);
}

.analytics-card h3 {
    color: #666;
    font-size: 15px;
    margin-bottom: 12px;
}

.analytics-card .value {
    color: #1b263b;
    font-size: 27px;
    font-weight: bold;
}

.section-title {
    color: #1b263b;
    margin-top: 38px;
    margin-bottom: 20px;

    border-bottom: 2px solid #d4af37;
    padding-bottom: 10px;
}

.highlight-grid {
    display: grid;
    grid-template-columns: repeat(3, 1fr);
    gap: 22px;
}

.highlight-card {
    background: white;
    padding: 27px;
    border-radius: 12px;

    box-shadow: 0 5px 18px rgba(0,0,0,0.12);
}

.highlight-card h3 {
    color: #666;
    margin-bottom: 12px;
}

.highlight-card .main-text {
    color: #1b263b;
    font-size: 27px;
    font-weight: bold;
}

.highlight-card .sub-text {
    color: #777;
    margin-top: 8px;
}

.advisor-section {
    margin-top: 40px;
    background: white;
    padding: 30px;
    border-radius: 14px;

    border-left: 7px solid #6f42c1;

    box-shadow: 0 6px 20px rgba(0,0,0,0.12);
}

.advisor-heading {
    display: flex;
    align-items: center;
    gap: 15px;

    margin-bottom: 22px;
}

.advisor-icon {
    width: 55px;
    height: 55px;

    border-radius: 50%;
    background: #6f42c1;
    color: white;

    display: flex;
    align-items: center;
    justify-content: center;

    font-size: 20px;
    font-weight: bold;
}

.advisor-heading h2 {
    color: #1b263b;
    margin-bottom: 4px;
}

.advisor-heading p {
    color: #777;
}

.insight-list {
    display: grid;
    gap: 14px;
}

.insight-item {
    background: #f8f6fc;
    border: 1px solid #e1d8f2;
    border-radius: 9px;

    padding: 16px 18px;

    display: flex;
    align-items: flex-start;
    gap: 12px;

    color: #333;
    line-height: 1.7;
}

.insight-number {
    min-width: 30px;
    height: 30px;

    background: #6f42c1;
    color: white;

    border-radius: 50%;

    display: flex;
    align-items: center;
    justify-content: center;

    font-size: 13px;
    font-weight: bold;
}

.empty-insight {
    padding: 18px;
    text-align: center;

    background: #f4f6f9;
    border-radius: 8px;
    color: #666;
}

.footer {
    text-align: center;
    margin-top: 40px;
    padding-bottom: 25px;

    color: #777;
    font-size: 14px;
}

@media (max-width: 950px) {

    .analytics-grid {
        grid-template-columns: repeat(2, 1fr);
    }

    .highlight-grid {
        grid-template-columns: 1fr;
    }
}

@media (max-width: 650px) {

    .analytics-grid {
        grid-template-columns: 1fr;
    }

    .analytics-header {
        flex-direction: column;
        gap: 15px;
        text-align: center;
    }

    .advisor-heading {
        flex-direction: column;
        text-align: center;
    }
}

</style>

</head>

<body>

<div class="analytics-header">

    <h1>
        Jewelry Workshop Management System
    </h1>

    <a href="dashboard.jsp">
        Back to Dashboard
    </a>

</div>

<div class="analytics-container">

    <div class="page-title">

        <h2>Sales Analytics</h2>

        <p>
            Monitor customers, orders, revenue,
            weight sold and product performance.
        </p>

    </div>

    <div class="analytics-grid">

        <div class="analytics-card">

            <h3>Total Customers</h3>

            <div class="value">
                <%= analytics.getTotalCustomers() %>
            </div>

        </div>

        <div class="analytics-card">

            <h3>Total Orders</h3>

            <div class="value">
                <%= analytics.getTotalOrders() %>
            </div>

        </div>

        <div class="analytics-card">

            <h3>Total Revenue</h3>

            <div class="value">
                ₹ <%= String.format("%.2f",
                        analytics.getTotalRevenue()) %>
            </div>

        </div>

        <div class="analytics-card">

            <h3>Total Weight Sold</h3>

            <div class="value">
                <%= String.format("%.2f",
                        analytics.getTotalWeight()) %> g
            </div>

        </div>

        <div class="analytics-card">

            <h3>This Month Revenue</h3>

            <div class="value">
                ₹ <%= String.format("%.2f",
                        analytics.getMonthlyRevenue()) %>
            </div>

        </div>

        <div class="analytics-card">

            <h3>This Month Weight</h3>

            <div class="value">
                <%= String.format("%.2f",
                        analytics.getMonthlyWeight()) %> g
            </div>

        </div>

        <div class="analytics-card">

            <h3>This Year Revenue</h3>

            <div class="value">
                ₹ <%= String.format("%.2f",
                        analytics.getYearlyRevenue()) %>
            </div>

        </div>

        <div class="analytics-card">

            <h3>This Year Weight</h3>

            <div class="value">
                <%= String.format("%.2f",
                        analytics.getYearlyWeight()) %> g
            </div>

        </div>

    </div>

    <h2 class="section-title">
        Product Performance
    </h2>

    <div class="highlight-grid">

        <div class="highlight-card">

            <h3>Top-Selling Item</h3>

            <div class="main-text">
                <%= analytics.getTopItem() %>
            </div>

            <div class="sub-text">
                <%= analytics.getTopItemCount() %> order(s)
            </div>

        </div>

        <div class="highlight-card">

            <h3>Most-Used Metal</h3>

            <div class="main-text">
                <%= analytics.getTopMetal() %>
            </div>

            <div class="sub-text">
                <%= analytics.getTopMetalCount() %> order(s)
            </div>

        </div>

        <div class="highlight-card">

            <h3>Pending Orders</h3>

            <div class="main-text">
                <%= analytics.getPendingOrders() %>
            </div>

            <div class="sub-text">
                Orders waiting for completion
            </div>

        </div>

    </div>

    <!-- AI Business Advisor -->

    <div class="advisor-section">

        <div class="advisor-heading">

            <div class="advisor-icon">
                AI
            </div>

            <div>

                <h2>AI Business Advisor</h2>

                <p>
                    Recommendations generated from current
                    workshop sales and order data.
                </p>

            </div>

        </div>

        <%
            if (insights != null && !insights.isEmpty()) {
        %>

        <div class="insight-list">

            <%
                int insightNumber = 1;

                for (String insight : insights) {
            %>

            <div class="insight-item">

                <div class="insight-number">
                    <%= insightNumber %>
                </div>

                <div>
                    <%= insight %>
                </div>

            </div>

            <%
                    insightNumber++;
                }
            %>

        </div>

        <%
            } else {
        %>

        <div class="empty-insight">
            No business recommendations are available.
        </div>

        <%
            }
        %>

    </div>

    <div class="footer">

        Jewelry Workshop Sales Analytics and Business Advisor

    </div>

</div>

</body>
</html>