<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.freshFoods.model.Cart,com.freshFoods.model.CartItem, java.util.Map" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>CheckOut Page</title>

<!-- Bootstrap CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<script defer src="https://use.fontawesome.com/releases/v5.15.4/js/all.js"></script>
<meta name="viewport" content="width=device-width, initial-scale=1">

<style>
    body {
        background: linear-gradient(rgba(0,0,0,0.7), rgba(0,0,0,0.7)), 
                    url('https://images.unsplash.com/photo-1600891964599-f61ba0e24092?auto=format&fit=crop&w=1950&q=80') no-repeat center center fixed;
        background-size: cover;
        font-family: 'Segoe UI', sans-serif;
        color: #fff;
    }
    h1, h5, label {
        color: #fff;
    }
    .card {
        border: none;
        border-radius: 15px;
        background: rgba(255,255,255,0.1);
        color: #fff;
    }
    .table {
        background: rgba(255,255,255,0.1);
        border-radius: 10px;
        color: #fff;
    }
    .table th{
    color: #fff;
    } 
    
    .table td {
    
        color: black;
    }
    .table-dark th {
        background: rgba(0,0,0,0.6);
        border-color: #444;
    }
    .btn-primary {
        background-color: #28a745;
        border: none;
    }
    .btn-primary:hover {
        background-color: #218838;
    }
    .btn-outline-secondary {
        border-color: #fff;
        color: #fff;
    }
    .btn-outline-secondary:hover {
        background-color: #fff;
        color: #000;
    }
</style>
</head>

<body>

<%
    // Check if order is confirmed
    String confirmed = request.getParameter("confirmed");
    Cart cart = (Cart)session.getAttribute("cart");
    double subtotal = 0.0;
    if (cart != null) {
        for (CartItem item : cart.getItems().values()) {
            subtotal += item.getPrice() * item.getQuantity();
        }
    }
%>

<div class="container mt-5">
    <% if ("true".equals(confirmed)) { %>
        <!-- Thank You Message -->
        <div class="text-center my-5">
            <h1 class="text-success fw-bold"><i class="fas fa-check-circle"></i> Thank You!</h1>
            <p class="lead">Your order has been placed successfully.</p>
            <p>We’ll deliver your food soon 🚚🍴</p>
            <a href="home.jsp" class="btn btn-primary mt-3">Back to Home</a>
        </div>
    <% } else { %>
        <!-- Checkout Form -->
        <h1 class="mb-4 text-center">Order Summary (<%= cart != null ? cart.getItems().size() : 0 %> items)</h1>
        
        <div class="row">
            <div class="col-md-8 mb-4">
                <table class="table table-bordered shadow-sm">
                    <thead class="table-dark">
                        <tr>
                            <th>Item</th>
                            <th>Price</th>
                            <th>Quantity</th>
                            <th>Subtotal</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% 
                        if(cart != null && !cart.getItems().isEmpty()) {
                            for (CartItem item : cart.getItems().values()) {
                        %>
                        <tr>
                            <td><%= item.getItemname() %></td>
                            <td>₹<%= String.format("%.2f", item.getPrice()) %></td>
                            <td><%= item.getQuantity() %></td>
                            <td>₹<%= String.format("%.2f", item.getPrice() * item.getQuantity()) %></td>
                        </tr>
                        <% } } else { %>
                        <tr>
                            <td colspan="4" class="text-center">Your cart is empty!</td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
                <a href="cart.jsp" class="btn btn-outline-secondary mt-3">
                    <i class="fas fa-angle-double-left"></i> Go Back
                </a>
            </div>

            <!-- Order Summary -->
            <div class="col-md-4">
                <div class="card shadow-sm">
                    <div class="card-body">
                        <h5 class="card-title">Order Summary</h5>
                        <dl class="row">
                            <dt class="col-sm-8">Subtotal:</dt>
                            <dd class="col-sm-4 text-end">₹<%= String.format("%.2f", subtotal) %></dd>
                            <dt class="col-sm-8">GST (10%):</dt>
                            <dd class="col-sm-4 text-end">₹<%= String.format("%.2f", subtotal * 0.1) %></dd>
                        </dl>
                        <hr>
                        <dl class="row">
                            <dt class="col-sm-8">Grand Total:</dt>
                            <dd class="col-sm-4 text-end"><strong>₹<%= String.format("%.2f", subtotal * 1.1) %></strong></dd>
                        </dl>

                        <!-- Confirm Order Form -->
                        <form method="post">
                            <div class="mb-3">
                                <label for="paymentMode" class="form-label">Payment Method</label>
                                <select class="form-select" id="paymentMode" name="paymentMode" required>
                                    <option selected disabled value="">Choose...</option>
                                    <option value="PhonePay">PhonePay</option>
                                    <option value="CashOnDelivery">Cash on Delivery</option>
                                    <option value="GooglePay">Google Pay</option>
                                </select>
                            </div>

                            <div class="mb-3">
                                <label for="address" class="form-label fw-semibold">Shipping Address</label>
                                <textarea class="form-control" id="address" name="address"
                                          placeholder="Enter your delivery address" rows="3" required></textarea>
                            </div>

                            <input type="hidden" name="confirmed" value="true">
                            <button type="submit" class="btn btn-primary w-100">
                                Confirm Order
                            </button>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    <% } %>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
