<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.Map" %>
<%@ page import="com.freshFoods.model.Cart" %>
<%@ page import="com.freshFoods.model.CartItem" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Shopping Cart</title>

<!-- Bootstrap CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<style>
body {
        /* Full screen background image */
        background: linear-gradient(rgba(0,0,0,0.6), rgba(0,0,0,0.6)), 
                    url('https://images.unsplash.com/photo-1504674900247-0877df9cc836?auto=format&fit=crop&w=1950&q=80') no-repeat center center fixed;
        background-size: cover;
        font-family: 'Segoe UI', sans-serif;
    }
    </style>
</head>
<body class="bg-light">

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
  <div class="container">
    <a class="navbar-brand fw-bold" href="#">🍴FreshFoods</a>
  </div>
</nav>

<!-- Page Content -->
<div class="container my-5">
    <div class="row">
        <div class="col-lg-10 mx-auto">

            <div class="card shadow-sm border-0">
                <div class="card-header bg-success text-white">
                    <h3 class="mb-0">🛒 Your Shopping Cart</h3>
                </div>
                <div class="card-body">

                    <%
                        Cart cart = (Cart) session.getAttribute("cart");
                        if (cart != null && !cart.getItems().isEmpty()) {
                    %>
                    <div class="table-responsive">
                        <table class="table table-hover align-middle text-center">
                            <thead class="table-dark">
                                <tr>
                                    <th>Item Name</th>
                                    <th style="width: 150px;">Quantity</th>
                                    <th>Price</th>
                                    <th>Total</th>
                                </tr>
                            </thead>
                            <tbody>
                                <%
                                    double totalPrice = 0.0;
                                    Map<Integer, CartItem> items = cart.getItems();
                                    for (CartItem item : items.values()) {
                                        double itemTotal = item.getPrice() * item.getQuantity();
                                        totalPrice += itemTotal;
                                %>
                                <tr>
                                    <td class="text-start"><%= item.getItemname() %></td>
                                    <td>
                                        <form action="updateCart" method="post" class="d-inline">
                                            <input type="hidden" name="itemId" value="<%= item.getItemid() %>">
                                            <input type="number" name="quantity" 
                                                   class="form-control text-center"
                                                   value="<%= item.getQuantity() %>" 
                                                   min="1" readonly>
                                        </form>
                                    </td>
                                    <td>₹<%= String.format("%.2f", item.getPrice()) %></td>
                                    <td>₹<%= String.format("%.2f", itemTotal) %></td>
                                </tr>
                                <% } %>
                                <tr class="fw-bold">
                                    <td colspan="3" class="text-end">Grand Total:</td>
                                    <td>₹<%= String.format("%.2f", totalPrice) %></td>
                                </tr>
                            </tbody>
                        </table>
                    </div>

                    <div class="d-flex justify-content-between mt-4">
                        <a href="home.jsp" class="btn btn-outline-secondary">
                            ← Continue Shopping
                        </a>
                        <a href="checkout.jsp" class="btn btn-success">
                            Proceed to Checkout →
                        </a>
                    </div>

                    <%
                        } else {
                    %>
                    <div class="alert alert-info text-center fs-5">
                        Your cart is empty. <a href="shop.jsp" class="alert-link">Start Shopping</a> 🛍️
                    </div>
                    <%
                        }
                    %>

                </div>
            </div>

        </div>
    </div>
</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
