<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="com.jewelry.model.Invoice" %>

<%
    Invoice invoice =
            (Invoice) request.getAttribute("invoice");

    if (invoice == null) {
        response.sendRedirect("error.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>Jewelry Invoice</title>

<style>

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: "Segoe UI", Arial, sans-serif;
}

body {
    background: #f4f6f9;
    padding: 30px;
    color: #222;
}

.invoice-container {
    max-width: 900px;
    margin: auto;
    background: white;
    padding: 40px;
    border-radius: 12px;
    box-shadow: 0 8px 25px rgba(0,0,0,0.15);
}

.invoice-header {
    display: flex;
    justify-content: space-between;
    align-items: flex-start;
    border-bottom: 3px solid #d4af37;
    padding-bottom: 22px;
    margin-bottom: 28px;
}

.shop-title h1 {
    color: #1b263b;
    font-size: 30px;
    margin-bottom: 8px;
}

.shop-title p {
    color: #666;
    line-height: 1.6;
}

.invoice-info {
    text-align: right;
}

.invoice-info h2 {
    color: #d4af37;
    font-size: 27px;
    margin-bottom: 10px;
}

.invoice-info p {
    margin: 5px 0;
}

.section {
    margin-bottom: 28px;
}

.section h3 {
    background: #1b263b;
    color: white;
    padding: 11px 15px;
    border-radius: 6px 6px 0 0;
    font-size: 18px;
}

.details-grid {
    display: grid;
    grid-template-columns: repeat(2, 1fr);
    border: 1px solid #ddd;
    border-top: none;
}

.detail-item {
    padding: 13px 15px;
    border-bottom: 1px solid #ddd;
}

.detail-item:nth-child(odd) {
    border-right: 1px solid #ddd;
}

.detail-item strong {
    color: #1b263b;
}

.amount-table {
    width: 100%;
    border-collapse: collapse;
}

.amount-table th {
    background: #1b263b;
    color: white;
    padding: 13px;
    text-align: left;
}

.amount-table td {
    padding: 14px;
    border-bottom: 1px solid #ddd;
}

.balance-row {
    background: #fff8df;
    font-weight: bold;
    color: #9a7000;
}

.invoice-footer {
    margin-top: 35px;
    padding-top: 20px;
    border-top: 1px solid #ddd;
    text-align: center;
    color: #666;
}

.action-buttons {
    margin-top: 30px;
    text-align: center;
}

.action-buttons button,
.action-buttons a {
    display: inline-block;
    padding: 12px 22px;
    margin: 5px;
    border: none;
    border-radius: 6px;
    text-decoration: none;
    font-size: 15px;
    font-weight: bold;
    cursor: pointer;
}

.print-button {
    background: #d4af37;
    color: white;
}

.print-button:hover {
    background: #b8860b;
}

.back-button {
    background: #1b263b;
    color: white;
}

.back-button:hover {
    background: #30415d;
}

@media(max-width: 700px) {

    body {
        padding: 10px;
    }

    .invoice-container {
        padding: 22px;
    }

    .invoice-header {
        flex-direction: column;
        gap: 20px;
    }

    .invoice-info {
        text-align: left;
    }

    .details-grid {
        grid-template-columns: 1fr;
    }

    .detail-item:nth-child(odd) {
        border-right: none;
    }
}

@media print {

    body {
        background: white;
        padding: 0;
    }

    .invoice-container {
        box-shadow: none;
        border-radius: 0;
        max-width: 100%;
    }

    .action-buttons {
        display: none;
    }
}

</style>

</head>

<body>

<div class="invoice-container">

    <div class="invoice-header">

        <div class="shop-title">

            <h1>Jewelry Workshop</h1>

            <p>
                Jewelry Workshop Management System<br>
                Erode, Tamil Nadu
            </p>

        </div>

        <div class="invoice-info">

            <h2>INVOICE</h2>

            <p>
                <strong>Invoice No:</strong>
                INV-<%= invoice.getPaymentId() %>
            </p>

            <p>
                <strong>Payment Date:</strong>
                <%= invoice.getPaymentDate() %>
            </p>

        </div>

    </div>

    <div class="section">

        <h3>Customer Details</h3>

        <div class="details-grid">

            <div class="detail-item">
                <strong>Customer ID:</strong>
                <%= invoice.getCustomerId() %>
            </div>

            <div class="detail-item">
                <strong>Customer Name:</strong>
                <%= invoice.getCustomerName() %>
            </div>

            <div class="detail-item">
                <strong>Phone Number:</strong>
                <%= invoice.getPhoneNumber() %>
            </div>

            <div class="detail-item">
                <strong>Address:</strong>
                <%= invoice.getAddress() %>
            </div>

        </div>

    </div>

    <div class="section">

        <h3>Order Details</h3>

        <div class="details-grid">

            <div class="detail-item">
                <strong>Order ID:</strong>
                <%= invoice.getOrderId() %>
            </div>

            <div class="detail-item">
                <strong>Item Type:</strong>
                <%= invoice.getItemType() %>
            </div>

            <div class="detail-item">
                <strong>Metal Type:</strong>
                <%= invoice.getMetalType() %>
            </div>

            <div class="detail-item">
                <strong>Weight:</strong>
                <%= invoice.getWeight() %> grams
            </div>

            <div class="detail-item">
                <strong>Order Date:</strong>
                <%= invoice.getOrderDate() %>
            </div>

            <div class="detail-item">
                <strong>Delivery Date:</strong>
                <%= invoice.getDeliveryDate() %>
            </div>

            <div class="detail-item">
                <strong>Order Status:</strong>
                <%= invoice.getOrderStatus() %>
            </div>

        </div>

    </div>

    <div class="section">

        <h3>Payment Summary</h3>

        <table class="amount-table">

            <tr>
                <th>Description</th>
                <th>Amount</th>
            </tr>

            <tr>
                <td>Total Amount</td>
                <td>₹ <%= String.format("%.2f", invoice.getTotalAmount()) %></td>
            </tr>

            <tr>
                <td>Advance Amount</td>
                <td>₹ <%= String.format("%.2f", invoice.getAdvanceAmount()) %></td>
            </tr>

            <tr class="balance-row">
                <td>Balance Amount</td>
                <td>₹ <%= String.format("%.2f", invoice.getBalanceAmount()) %></td>
            </tr>

        </table>

    </div>

    <div class="invoice-footer">

        <p>Thank you for choosing our jewelry workshop.</p>
        <p>This is a computer-generated invoice.</p>

    </div>

    <div class="action-buttons">

        <button class="print-button"
                onclick="window.print()">
            Print / Save as PDF
        </button>

        <a href="viewPayments"
           class="back-button">
            Back to Payments
        </a>

    </div>

</div>

</body>
</html>