<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>Customer Management</title>

<link rel="stylesheet" href="css/style.css">

</head>

<body>


<div class="container">


    <div class="header">
        <h1>Jewelry Workshop Management System</h1>
        <p>Customer Registration</p>
    </div>



    <div class="card">

        <h2>Add Customer</h2>


        <form action="addCustomer" method="post">


            <div class="input-group">

                <label>Customer Name</label>

                <input type="text" 
                       name="name"
                       placeholder="Enter customer name"
                       required>

            </div>



            <div class="input-group">

                <label>Phone Number</label>

                <input type="text"
                       name="phone_number"
                       placeholder="Enter phone number"
                       required>

            </div>




            <div class="input-group">

                <label>Address</label>

                <textarea name="address"
                          placeholder="Enter customer address"
                          required></textarea>

            </div>




            <button type="submit">
                Add Customer
            </button>


        </form>


    </div>


</div>


</body>
</html>