<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Order Added</title>

<link rel="stylesheet" href="css/style.css">

</head>
<body>

<div class="container">

    <div class="header">
        <h1>Jewelry Workshop Management System</h1>
        <p>Order Management</p>
    </div>

    <div class="card">

        <h2>Order Added Successfully!</h2>

        <p style="text-align:center; margin-bottom:20px;">
            The order details have been saved.
        </p>

        <a href="order.jsp">
            <button type="button">Add Another Order</button>
        </a>

        <div style="text-align:center; margin-top:20px;">
            <a href="dashboard.jsp">Back to Dashboard</a>
        </div>

    </div>

</div>

</body>
</html>