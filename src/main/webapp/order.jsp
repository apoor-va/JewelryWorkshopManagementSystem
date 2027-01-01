<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Order</title>

<link rel="stylesheet" href="css/style.css">

<style>
.order-card {
    width: 620px;
}

.form-row {
    display: flex;
    gap: 18px;
}

.form-row .input-group {
    flex: 1;
}

select {
    width: 100%;
    padding: 12px;
    border: 1px solid #ccc;
    border-radius: 6px;
    font-size: 15px;
    background: white;
}

.nav-links {
    margin-top: 25px;
    text-align: center;
}

.nav-links a {
    text-decoration: none;
    color: #1b263b;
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
        <p>Order Management</p>
    </div>

    <div class="card order-card">

        <h2>Create New Order</h2>

        <form action="addOrder" method="post">

            <div class="input-group">
                <label>Customer ID</label>
                <input type="number"
                       name="customer_id"
                       placeholder="Enter customer ID"
                       min="1"
                       required>
            </div>

            <div class="form-row">

                <div class="input-group">
                    <label>Item Type</label>

                    <select name="item_type" required>
                        <option value="">Select item</option>
                        <option value="Ring">Ring</option>
                        <option value="Chain">Chain</option>
                        <option value="Necklace">Necklace</option>
                        <option value="Bangle">Bangle</option>
                        <option value="Earrings">Earrings</option>
                        <option value="Bracelet">Bracelet</option>
                        <option value="Pendant">Pendant</option>
                    </select>
                </div>

                <div class="input-group">
                    <label>Metal Type</label>

                    <select name="metal_type" required>
                        <option value="">Select metal</option>
                        <option value="Gold">Gold</option>
                        <option value="Silver">Silver</option>
                        <option value="Platinum">Platinum</option>
                        <option value="Diamond">Diamond</option>
                    </select>
                </div>

            </div>

            <div class="input-group">
                <label>Weight in Grams</label>
                <input type="number"
                       name="weight"
                       placeholder="Enter weight"
                       min="0.01"
                       step="0.01"
                       required>
            </div>

            <div class="form-row">

                <div class="input-group">
                    <label>Order Date</label>
                    <input type="date"
                           name="order_date"
                           required>
                </div>

                <div class="input-group">
                    <label>Delivery Date</label>
                    <input type="date"
                           name="delivery_date"
                           required>
                </div>

            </div>

            <div class="input-group">
                <label>Order Status</label>

                <select name="status" required>
                    <option value="Pending">Pending</option>
                    <option value="In Progress">In Progress</option>
                    <option value="Ready">Ready</option>
                    <option value="Delivered">Delivered</option>
                </select>
            </div>

            <button type="submit">
                Create Order
            </button>

        </form>

        <div class="nav-links">
            <a href="dashboard.jsp">Dashboard</a>
            <a href="customer.jsp">Customers</a>
            <a href="payment.jsp">Payments</a>
        </div>

    </div>

</div>

</body>
</html>