<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
    if (session.getAttribute("username") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>Dashboard - Jewelry Workshop Management System</title>

<link rel="stylesheet" href="css/style.css">

<style>

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

.dashboard-body {
    background: #f4f6f9;
    min-height: 100vh;
    font-family: "Segoe UI", Arial, sans-serif;
}

.dashboard-header {
    background: #1b263b;
    color: white;
    padding: 22px 40px;
    display: flex;
    justify-content: space-between;
    align-items: center;
}

.dashboard-header h1 {
    font-size: 25px;
    margin: 0;
}

.header-right {
    display: flex;
    align-items: center;
    gap: 18px;
}

.welcome-text {
    color: #d8deea;
    font-size: 14px;
}

.logout-button {
    color: white;
    text-decoration: none;
    background: #b8860b;
    padding: 10px 18px;
    border-radius: 6px;
    font-weight: bold;
}

.logout-button:hover {
    background: #996f00;
}

.dashboard-container {
    width: 90%;
    max-width: 1150px;
    margin: 45px auto;
}

.dashboard-title {
    text-align: center;
    margin-bottom: 35px;
}

.dashboard-title h2 {
    color: #1b263b;
    font-size: 30px;
    margin-bottom: 8px;
}

.dashboard-title p {
    color: #666;
    line-height: 1.6;
}

.dashboard-grid {
    display: grid;
    grid-template-columns: repeat(2, 1fr);
    gap: 25px;
}

.dashboard-card {
    background: white;
    border-radius: 12px;
    padding: 30px;
    box-shadow: 0 5px 18px rgba(0, 0, 0, 0.12);
    transition: transform 0.3s, box-shadow 0.3s;
    border-left: 6px solid #d4af37;
}

.dashboard-card:hover {
    transform: translateY(-5px);
    box-shadow: 0 9px 25px rgba(0, 0, 0, 0.18);
}

.dashboard-card h3 {
    color: #1b263b;
    margin-bottom: 12px;
    font-size: 22px;
}

.dashboard-card p {
    color: #666;
    line-height: 1.7;
    margin-bottom: 22px;
}

.card-buttons {
    display: flex;
    flex-wrap: wrap;
    gap: 10px;
}

.card-buttons a {
    display: inline-block;
    text-decoration: none;
    background: #d4af37;
    color: white;
    padding: 11px 18px;
    border-radius: 6px;
    font-weight: bold;
    transition: background 0.2s;
}

.card-buttons a:hover {
    background: #b8860b;
}

.card-buttons .secondary-button {
    background: #1b263b;
}

.card-buttons .secondary-button:hover {
    background: #30415d;
}

.analytics-card {
    border-left-color: #1b8a5a;
}

.analytics-card .card-buttons a {
    background: #1b8a5a;
}

.analytics-card .card-buttons a:hover {
    background: #136b44;
}

.footer {
    text-align: center;
    margin-top: 45px;
    color: #777;
    font-size: 14px;
    padding-bottom: 25px;
}

@media (max-width: 750px) {

    .dashboard-grid {
        grid-template-columns: 1fr;
    }

    .dashboard-header {
        flex-direction: column;
        gap: 15px;
        text-align: center;
        padding: 22px;
    }

    .header-right {
        flex-direction: column;
        gap: 10px;
    }

    .card-buttons {
        flex-direction: column;
    }

    .card-buttons a {
        text-align: center;
    }
}

</style>

</head>

<body class="dashboard-body">

<div class="dashboard-header">

    <h1>Jewelry Workshop Management System</h1>

    <div class="header-right">

        <span class="welcome-text">
            Welcome, <%= session.getAttribute("username") %>
        </span>

        <a href="logout" class="logout-button">
            Logout
        </a>

    </div>

</div>

<div class="dashboard-container">

    <div class="dashboard-title">

        <h2>Dashboard</h2>

        <p>
            Manage customers, orders, payments, search records
            and view workshop sales analytics.
        </p>

    </div>

    <div class="dashboard-grid">

        <!-- Customer Management -->

        <div class="dashboard-card">

            <h3>Customer Management</h3>

            <p>
                Add and view customer information including
                customer name, phone number and address.
            </p>

            <div class="card-buttons">

                <a href="customer.jsp">
                    Add Customer
                </a>

                <a href="viewCustomers"
                   class="secondary-button">
                    View Customers
                </a>

            </div>

        </div>

        <!-- Order Management -->

        <div class="dashboard-card">

            <h3>Order Management</h3>

            <p>
                Create and view jewelry orders with item type,
                metal, weight, order date, delivery date and status.
            </p>

            <div class="card-buttons">

                <a href="order.jsp">
                    Create Order
                </a>

                <a href="viewOrders"
                   class="secondary-button">
                    View Orders
                </a>

            </div>

        </div>

        <!-- Payment Management -->

        <div class="dashboard-card">

            <h3>Payment Management</h3>

            <p>
                Add and view total amount, advance payment,
                balance amount, payment date and printable invoices.
            </p>

            <div class="card-buttons">

                <a href="payment.jsp">
                    Add Payment
                </a>

                <a href="viewPayments"
                   class="secondary-button">
                    View Payments
                </a>

            </div>

        </div>

        <!-- Search Records -->

        <div class="dashboard-card">

            <h3>Search Records</h3>

            <p>
                Search a customer by ID and view their customer,
                order and payment information together.
            </p>

            <div class="card-buttons">

                <a href="search.jsp">
                    Search Records
                </a>

            </div>

        </div>

        <!-- Sales Analytics -->

        <div class="dashboard-card analytics-card">

            <h3>Sales Analytics</h3>

            <p>
                View total and monthly weight sold, revenue,
                top-selling products, most-used metal and pending orders.
            </p>

            <div class="card-buttons">

                <a href="analytics">
                    View Analytics
                </a>

            </div>

        </div>

    </div>

    <div class="footer">

        Jewelry Workshop Management System<br>
        Developed by Apoorva Verma P

    </div>

</div>

</body>
</html>