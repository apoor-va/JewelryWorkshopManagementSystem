<%@ page language="java"
contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%@ page import="java.util.List"%>
<%@ page import="com.jewelry.model.Payment"%>

<%

List<Payment> payments=(List<Payment>)request.getAttribute("payments");

%>

<!DOCTYPE html>

<html>

<head>

<meta charset="UTF-8">

<title>Payment Records</title>

<style>

body{

font-family:Arial;
background:#f4f4f4;
margin:0;

}

.header{

background:#1b263b;
color:white;
padding:20px;
text-align:center;

}

.page{

width:95%;
margin:auto;
margin-top:30px;

}

table{

width:100%;
border-collapse:collapse;
background:white;

}

th{

background:#1b263b;
color:white;
padding:12px;

}

td{

padding:12px;
border-bottom:1px solid #ddd;
text-align:center;

}

tr:hover{

background:#f5f5f5;

}

.button{

display:inline-block;
padding:10px 18px;
background:#d4af37;
color:white;
text-decoration:none;
border-radius:5px;
margin-top:20px;

}

.invoice-btn{

background:#1b263b;
color:white;
padding:8px 15px;
border-radius:5px;
text-decoration:none;

}

.invoice-btn:hover{

background:#30415d;

}

</style>

</head>

<body>

<div class="header">

<h1>Jewelry Workshop Management System</h1>

<p>Payment Records</p>

</div>

<div class="page">

<table>

<tr>

<th>Payment ID</th>
<th>Order ID</th>
<th>Total Amount</th>
<th>Advance Amount</th>
<th>Balance Amount</th>
<th>Payment Date</th>
<th>Invoice</th>

</tr>

<%

if(payments!=null){

for(Payment payment:payments){

%>

<tr>

<td><%=payment.getPayment_id()%></td>

<td><%=payment.getOrder_id()%></td>

<td>₹ <%=payment.getTotal_amount()%></td>

<td>₹ <%=payment.getAdvance_amount()%></td>

<td>₹ <%=payment.getBalance_amount()%></td>

<td><%=payment.getPayment_date()%></td>

<td>

<a class="invoice-btn"
href="invoice?payment_id=<%=payment.getPayment_id()%>">

View Invoice

</a>

</td>

</tr>

<%

}

}

%>

</table>

<br>

<a href="dashboard.jsp" class="button">

Back to Dashboard

</a>

</div>

</body>

</html>