<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.ArrayList" %>
<%@ page import="com.freshFoods.model.Restaurant" %>
<%@ page import="com.freshFoods.model.User" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Restaurants</title>

<!-- Bootstrap CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
    body {
        background: linear-gradient(rgba(0,0,0,0.6), rgba(0,0,0,0.6)), 
                    url('https://images.unsplash.com/photo-1504674900247-0877df9cc836?auto=format&fit=crop&w=1950&q=80') no-repeat center center fixed;
        background-size: cover;
        font-family: 'Segoe UI', sans-serif;
    }
    .restaurant-card {
        border: none;
        border-radius: 15px;
        transition: all 0.3s ease-in-out;
    }
    .restaurant-card:hover {
        transform: translateY(-5px);
        box-shadow: 0px 8px 20px rgba(0,0,0,0.1);
    }
    .restaurant-card img {
        height: 200px;
        object-fit: cover;
        border-radius: 15px 15px 0 0;
    }
</style>
</head>
<body>

<% User user = (User) session.getAttribute("UserLoginDetails"); %>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
  <div class="container">
    <a class="navbar-brand fw-bold" href="#">🍴FreshFoods</a>
    <div class="d-flex">
      <span class="navbar-text text-white me-3">
        👋 Welcome, <%= user.getUserName() %>
      </span>
      <a href="login.jsp" class="btn btn-outline-light btn-sm">Logout</a>
    </div>
  </div>
</nav>

<!-- Main Content -->
<main class="container my-5">
    <h2 class="text-center mb-4 text-white">Available Restaurants</h2>

    <div class="row g-4">
        <!-- Loop through the restaurant list -->
        <%
            ArrayList<Restaurant> restaurantlist = (ArrayList<Restaurant>) session.getAttribute("restaurantList");
            if (restaurantlist != null) {
                for (Restaurant restaurant : restaurantlist) {
        %>
        <div class="col-md-4">
            <div class="card restaurant-card shadow-sm">
                <img src="<%= restaurant.getImage() %>" class="card-img-top" alt="Restaurant Image">
                <div class="card-body">
                    <h5 class="card-title"><%= restaurant.getRestaurantName() %></h5>
                    <p class="card-text mb-1"><strong>Type:</strong> <%= restaurant.getCuisineType() %></p>
                    <p class="card-text mb-1"><strong>Delivery Time:</strong> <%= restaurant.getDeliveryTime() %> mins</p>
                    <p class="card-text mb-1"><strong>Rating:</strong> <%= restaurant.getRating() %> ⭐</p>
                    <p class="card-text"><small class="text-muted"><%= restaurant.getRestaurantAddress() %></small></p>
                    <a href="GetMenu?resId=<%=restaurant.getRestaurantId()%>" class="btn btn-success w-100">
                        View Menu →
                    </a>
                </div>
            </div>
        </div>
        <%
                }
            }
        %>
    </div>
</main>

<!-- Footer -->
<footer class="bg-dark text-white text-center py-3 mt-5">
    <p class="mb-0">&copy; 2024 FreshFoods. All Rights Reserved.</p>
</footer>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
