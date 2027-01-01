<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="com.jewelry.model.Customer" %>
<%@ page import="com.jewelry.model.Order" %>
<%@ page import="com.jewelry.model.Payment" %>

<%
    Customer customer =
            (Customer) request.getAttribute("customer");

    List<Order> orders =
            (List<Order>) request.getAttribute("orders");

    List<Payment> payments =
            (List<Payment>) request.getAttribute("payments");

    if (customer == null) {
        response.sendRedirect("search.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">

<title>Search Results</title>

<link rel="stylesheet" href="css/style.css">

<style>

.result-container {
    width: 94%;
    max-width: 1150px;
    margin: 35px auto;
}

.result-section {
    background: white;
    padding: 25px;
    margin-bottom: 25px;
    border-radius: 12px;
    box-shadow: 0 5px 18px rgba(0, 0, 0, 0.12);
}

.result-section h2 {
    color: #1b263b;
    margin-bottom: 20px;
    border-bottom: 2px solid #d4af37;
    padding-bottom: 10px;
}

.customer-grid {
    display: grid;
    grid-template-columns: repeat(2, 1fr);
    gap: 16px;
}

.detail-box {
    background: #f7f8fa;
    padding: 14px;
    border-radius: 7px;
}

.detail-box strong {
    color: #1b263b;
}

.table-wrapper {
    overflow-x: auto;
}

table {
    width: 100%;
    border-collapse: collapse;
    margin-top: 10px;
}

th {
    background: #1b263b;
    color: white;
    padding: 13px;
    text-align: left;
}

td {
    padding: 12px;
    border-bottom: 1px solid #ddd;
}

tr:hover {
    background: #f8f5eb;
}

.empty-message {
    background: #f4f6f9;
    padding: 15px;
    border-radius: 7px;
    color: #666;
    text-align: center;
}

.action-links {
    text-align: center;
    margin: 30px 0;
}

.action-links a {
    display: inline-block;
    text-decoration: none;
    background: #d4af37;
    color: white;
    padding: 11px 18px;
    border-radius: 6px;
    margin: 5px;
    font-weight: bold;
}

.action-links a:hover {
    background: #b8860b;
}

@media (max-width: 700px) {
    .customer-grid {
        grid-template-columns: 1fr;
    }
}

</style>
</head>

<body>

<div class="header">
    <h1>Jewelry Workshop Management System</h1>
    <p>Customer Search Results</p>
</div>

<div class="result-container">

    <div class="result-section">

        <h2>Customer Details</h2>

        <div class="customer-grid">

            <div class="detail-box">
                <strong>Customer ID:</strong>
                <%= customer.getId() %>
            </div>

            <div class="detail-box">
                <strong>Customer Name:</strong>
                <%= customer.getName() %>
            </div>

            <div class="detail-box">
                <strong>Phone Number:</strong>
                <%= customer.getPhone_number() %>
            </div>

            <div class="detail-box">
                <strong>Address:</strong>
                <%= customer.getAddress() %>
            </div>

        </div>

    </div>

    <div class="result-section">

        <h2>Order Details</h2>

        <%
            if (orders != null && !orders.isEmpty()) {
        %>

        <div class="table-wrapper">

            <table>

                <tr>
                    <th>Order ID</th>
                    <th>Item</th>
                    <th>Metal</th>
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
                    <td><%= order.getItem_type() %></td>
                    <td><%= order.getMetal_type() %></td>
                    <td><%= order.getWeight() %> g</td>
                    <td><%= order.getOrder_date() %></td>
                    <td><%= order.getDelivery_date() %></td>
                    <td><%= order.getStatus() %></td>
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
            No orders found for this customer.
        </div>

        <%
            }
        %>

    </div>

    <div class="result-section">

        <h2>Payment Details</h2>

        <%
            if (payments != null && !payments.isEmpty()) {
        %>

        <div class="table-wrapper">

            <table>

                <tr>
                    <th>Payment ID</th>
                    <th>Order ID</th>
                    <th>Total Amount</th>
                    <th>Advance</th>
                    <th>Balance</th>
                    <th>Payment Date</th>
                </tr>

                <%
                    for (Payment payment : payments) {
                %>

                <tr>
                    <td><%= payment.getPayment_id() %></td>
                    <td><%= payment.getOrder_id() %></td>
                    <td>₹<%= payment.getTotal_amount() %></td>
                    <td>₹<%= payment.getAdvance_amount() %></td>
                    <td>₹<%= payment.getBalance_amount() %></td>
                    <td><%= payment.getPayment_date() %></td>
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
            No payment records found for this customer.
        </div>

        <%
            }
        %>

    </div>

    <div class="action-links">

        <a href="search.jsp">New Search</a>

        <a href="dashboard.jsp">Dashboard</a>

    </div>

</div>

</body>
</html>