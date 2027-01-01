<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="com.jewelry.model.Order" %>

<%
    List<Order> orders =
            (List<Order>) request.getAttribute("orders");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>All Orders</title>

<link rel="stylesheet" href="css/style.css">

<style>

.page-container {
    width: 95%;
    max-width: 1200px;
    margin: 40px auto;
}

.table-card {
    background: white;
    padding: 28px;
    border-radius: 12px;
    box-shadow: 0 5px 18px rgba(0,0,0,0.12);
}

.table-card h2 {
    color: #1b263b;
    margin-bottom: 22px;
    border-bottom: 2px solid #d4af37;
    padding-bottom: 10px;
}

.table-wrapper {
    overflow-x: auto;
}

table {
    width: 100%;
    border-collapse: collapse;
}

th {
    background: #1b263b;
    color: white;
    padding: 13px;
    text-align: left;
}

td {
    padding: 13px;
    border-bottom: 1px solid #ddd;
}

tr:hover {
    background: #f8f5eb;
}

.empty-message {
    text-align: center;
    color: #666;
    padding: 25px;
}

.actions {
    margin-top: 25px;
    text-align: center;
}

.actions a {
    display: inline-block;
    text-decoration: none;
    background: #d4af37;
    color: white;
    padding: 11px 18px;
    border-radius: 6px;
    margin: 5px;
    font-weight: bold;
}

.actions a:hover {
    background: #b8860b;
}

.status {
    font-weight: bold;
}

</style>
</head>

<body>

<div class="header">
    <h1>Jewelry Workshop Management System</h1>
    <p>Order Records</p>
</div>

<div class="page-container">

    <div class="table-card">

        <h2>All Orders</h2>

        <%
            if (orders != null && !orders.isEmpty()) {
        %>

        <div class="table-wrapper">

            <table>

                <tr>
                    <th>Order ID</th>
                    <th>Customer ID</th>
                    <th>Item Type</th>
                    <th>Metal Type</th>
                    <th>Weight</th>
                    <th>Order Date</th>
                    <th>Delivery Date</th>
                    <th>Status</th>
                </tr>

                <%
                    for (Order order : orders) {
                %>

                <tr>
                    <td><%= order.getOrder_id() %></td>
                    <td><%= order.getCustomer_id() %></td>
                    <td><%= order.getItem_type() %></td>
                    <td><%= order.getMetal_type() %></td>
                    <td><%= order.getWeight() %> g</td>
                    <td><%= order.getOrder_date() %></td>
                    <td><%= order.getDelivery_date() %></td>
                    <td class="status"><%= order.getStatus() %></td>
                </tr>

                <%
                    }
                %>

            </table>

        </div>

        <%
            } else {
        %>

        <div class="empty-message">
            No order records found.
        </div>

        <%
            }
        %>

        <div class="actions">

            <a href="order.jsp">
                Create Order
            </a>

            <a href="dashboard.jsp">
                Dashboard
            </a>

        </div>

    </div>

</div>

</body>
</html>