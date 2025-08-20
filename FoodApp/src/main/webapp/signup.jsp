<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Sign-Up Page</title>

<!-- Bootstrap CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<!-- Font Awesome -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

<style>
    body {
        background: linear-gradient(rgba(0,0,0,0.6), rgba(0,0,0,0.6)), 
                    url('https://images.unsplash.com/photo-1504674900247-0877df9cc836?auto=format&fit=crop&w=1950&q=80') no-repeat center center fixed;
        background-size: cover;
        font-family: 'Segoe UI', sans-serif;
    }
    .register-card {
        max-width: 500px;
        margin: 70px auto;
        border-radius: 15px;
    }
    .icon {
        font-size: 50px;
        color: #198754;
        margin-bottom: 15px;
    }
    .input-group-text {
        background: #fff;
        border-right: none;
    }
    .form-control {
        border-left: none;
    }
</style>
</head>
<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
  <div class="container">
    <a class="navbar-brand fw-bold" href="login.jsp">🍴FreshFoods</a>
  </div>
</nav>

<!-- Sign-Up Form -->
<div class="container">
    <div class="card shadow-lg register-card">
        <div class="card-body p-5">
            <div class="text-center">
                <div class="icon">
                    <i class="fas fa-user-plus"></i>
                </div>
                <h3 class="mb-4">Create Account</h3>
            </div>

            <form action="UserRegister" method="post" novalidate>
                <!-- Name -->
                <div class="input-group mb-3">
                    <span class="input-group-text"><i class="fas fa-user"></i></span>
                    <input type="text" class="form-control" name="userName" placeholder="Name" required>
                </div>

                <!-- Email -->
                <div class="input-group mb-3">
                    <span class="input-group-text"><i class="fas fa-envelope"></i></span>
                    <input type="email" class="form-control" name="email" placeholder="Email" required>
                </div>

                <!-- Phone -->
                <div class="input-group mb-3">
                    <span class="input-group-text"><i class="fas fa-phone"></i></span>
                    <input type="number" class="form-control" name="phonenumber" placeholder="Phone Number" required>
                </div>

                <!-- Password -->
                <div class="input-group mb-3">
                    <span class="input-group-text"><i class="fas fa-lock"></i></span>
                    <input type="password" class="form-control" name="password" placeholder="Password" required>
                </div>

                <!-- Confirm Password -->
                <div class="input-group mb-3">
                    <span class="input-group-text"><i class="fas fa-lock"></i></span>
                    <input type="password" class="form-control" name="cpassword" placeholder="Confirm Password" required>
                </div>

               

                <!-- Submit -->
                <button type="submit" class="btn btn-success w-100">Register</button>

                <!-- Already have account -->
                <div class="text-center mt-3">
                    <h6>Already have an account? <a href="login.jsp">Login</a></h6>
                </div>
            </form>
        </div>
    </div>
</div>

<!-- Footer -->
<footer class="bg-dark text-white text-center py-3 mt-5">
    <p class="mb-0">&copy; 2024 TapFood. All Rights Reserved.</p>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
