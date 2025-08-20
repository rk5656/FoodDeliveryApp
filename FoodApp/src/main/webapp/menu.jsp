<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.freshFoods.model.Menu,com.freshFoods.model.Restaurant, java.util.ArrayList" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Menu</title>

<!-- Bootstrap CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
    body {
         background: linear-gradient(rgba(0,0,0,0.6), rgba(0,0,0,0.6)), 
                    url('https://images.unsplash.com/photo-1504674900247-0877df9cc836?auto=format&fit=crop&w=1950&q=80') no-repeat center center fixed;
        background-size: cover;
        font-family: 'Segoe UI', sans-serif;
    }
    .menu-card {
        border: none;
        border-radius: 15px;
        transition: all 0.3s ease-in-out;
    }
    .menu-card:hover {
        transform: translateY(-5px);
        box-shadow: 0px 8px 20px rgba(0,0,0,0.1);
    }
</style>
</head>
<body>

<% 
    ArrayList<Menu> menuList = (ArrayList<Menu>) session.getAttribute("menuList");
    String restaurantName = (String) session.getAttribute("restaurantName"); 
%>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
  <div class="container">
    <a class="navbar-brand fw-bold" href="home.jsp">🍴FreshFoods</a>
    <div class="d-flex">
      <a href="cart.jsp" class="btn btn-outline-light btn-sm me-2">🛒 View Cart</a>
      <a href="login.jsp" class="btn btn-outline-light btn-sm">Logout</a>
    </div>
  </div>
</nav>

<!-- Main Content -->
<div class="container my-5">
    <h2 class="text-center mb-4 text-white">🍴 Menu - <%= restaurantName %></h2>

    <div class="row g-4">
        <% if (menuList != null && !menuList.isEmpty()) {
            for (Menu menu : menuList) { %>
        <div class="col-md-4">
            <div class="card menu-card shadow-sm">
                <div class="card-body">
                    <h5 class="card-title"><%= menu.getItemName() %></h5>
                    <p class="card-text"><strong>Price:</strong> ₹<%= menu.getPrice() %></p>

                    <form action="CartServlet" method="post" class="d-flex align-items-center">
                        <input type="hidden" name="action" value="add">
                        <input type="hidden" name="menuId" value="<%= menu.getMenuId() %>">
                        <input type="hidden" name="restaurantId" value="<%= menu.getRestaurantId() %>">
                        <input type="hidden" name="itemName" value="<%= menu.getItemName() %>">
                        <input type="hidden" name="price" value="<%= menu.getPrice() %>">

                        <input type="number" name="quantity" value="1" min="1" 
                               class="form-control text-center me-2" style="width: 80px;">
                        <button type="submit" class="btn btn-success">
                            Add to Cart
                        </button>
                    </form>
                </div>
            </div>
        </div>
        <% } 
           } else { %>
        <div class="col-12">
            <div class="alert alert-info text-center fs-5">
                Menu items are not available at the moment.
            </div>
        </div>
        <% } %>
    </div>
</div>

<!-- Footer -->
<footer class="bg-dark text-white text-center py-3 mt-5">
    <p class="mb-0">&copy; 2024 FreshFoods. All Rights Reserved.</p>
</footer>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
