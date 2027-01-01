<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>Payment Management</title>

<link rel="stylesheet" href="css/style.css">

<style>

.payment-card{
    width:550px;
}

.form-row{
    display:flex;
    gap:15px;
}

.form-row .input-group{
    flex:1;
}

.nav-links{
    margin-top:20px;
    text-align:center;
}

.nav-links a{

    text-decoration:none;
    margin:10px;
    color:#1b263b;
    font-weight:bold;

}

.nav-links a:hover{

    color:#b8860b;

}

</style>

</head>

<body>

<div class="container">

    <div class="header">

        <h1>Jewelry Workshop Management System</h1>
        <p>Payment Management</p>

    </div>


    <div class="card payment-card">

        <h2>Payment Details</h2>

        <form action="addPayment" method="post">

            <div class="input-group">

                <label>Order ID</label>

                <input type="number"
                       name="order_id"
                       placeholder="Enter Order ID"
                       required>

            </div>


            <div class="input-group">

                <label>Total Amount (₹)</label>

                <input type="number"
                       step="0.01"
                       name="total_amount"
                       placeholder="Enter Total Amount"
                       required>

            </div>


            <div class="input-group">

                <label>Advance Amount (₹)</label>

                <input type="number"
                       step="0.01"
                       name="advance_amount"
                       placeholder="Enter Advance Amount"
                       required>

            </div>


            <div class="input-group">

                <label>Payment Date</label>

                <input type="date"
                       name="payment_date"
                       required>

            </div>


            <button type="submit">

                Save Payment

            </button>

        </form>


        <div class="nav-links">

            <a href="dashboard.jsp">Dashboard</a>

            <a href="customer.jsp">Customers</a>

            <a href="order.jsp">Orders</a>

        </div>


    </div>

</div>

</body>
</html>