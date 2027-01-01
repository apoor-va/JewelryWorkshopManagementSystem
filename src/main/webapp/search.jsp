<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">

<title>Search Records</title>

<link rel="stylesheet" href="css/style.css">

<style>

.search-card {
    width: 520px;
}

.search-description {
    text-align: center;
    color: #666;
    margin-bottom: 25px;
    line-height: 1.6;
}

.error-message {
    background: #ffe5e5;
    color: #b00020;
    border: 1px solid #ffb3b3;
    padding: 12px;
    border-radius: 6px;
    margin-bottom: 20px;
    text-align: center;
}

.nav-links {
    text-align: center;
    margin-top: 22px;
}

.nav-links a {
    color: #1b263b;
    text-decoration: none;
    font-weight: 600;
    margin: 0 10px;
}

.nav-links a:hover {
    color: #b8860b;
}

</style>
</head>

<body>

<div class="container">

    <div class="header">
        <h1>Jewelry Workshop Management System</h1>
        <p>Search Customer Records</p>
    </div>

    <div class="card search-card">

        <h2>Search by Customer ID</h2>

        <p class="search-description">
            Enter a customer ID to view the customer,
            order and payment details.
        </p>

        <%
            String errorMessage =
                    (String) request.getAttribute("errorMessage");

            if (errorMessage != null) {
        %>

        <div class="error-message">
            <%= errorMessage %>
        </div>

        <%
            }
        %>

        <form action="searchCustomer" method="get">

            <div class="input-group">

                <label>Customer ID</label>

                <input type="number"
                       name="customer_id"
                       min="1"
                       placeholder="Enter customer ID"
                       required>

            </div>

            <button type="submit">
                Search Records
            </button>

        </form>

        <div class="nav-links">
            <a href="dashboard.jsp">Dashboard</a>
            <a href="customer.jsp">Customers</a>
            <a href="order.jsp">Orders</a>
            <a href="payment.jsp">Payments</a>
        </div>

    </div>

</div>

</body>
</html>