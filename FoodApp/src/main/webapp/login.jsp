<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login | FreshFoods</title>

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
    .login-card {
        max-width: 450px;
        margin: 80px auto;
        border-radius: 15px;
        background: rgba(255, 255, 255, 0.9); /* white with slight transparency */
        backdrop-filter: blur(6px);
    }
    .navbar {
        background: rgba(0, 0, 0, 0.8) !important;
    }
</style>
</head>
<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-dark">
  <div class="container">
    <a class="navbar-brand fw-bold" href="login.jsp">🍴 FreshFoods</a>
  </div>
</nav>

<!-- Login Form -->
<div class="container">
    <div class="card shadow-lg login-card">
        <div class="card-body p-5">
            <h2 class="text-center mb-4">🔑 Login</h2>
            <p class="text-center text-muted">
                Or <a href="signup.jsp">Create an account</a>
            </p>

            <form action="Login" method="post">
                <!-- Email -->
                <div class="mb-3">
                    <label for="email" class="form-label fw-semibold">Email</label>
                    <input type="email" class="form-control" id="email" name="email"
                           placeholder="Enter email" required>
                </div>

                <!-- Password -->
                <div class="mb-3">
                    <label for="password" class="form-label fw-semibold">Password</label>
                    <input type="password" class="form-control" id="password" name="password"
                           placeholder="Enter password" required>
                </div>

                <!-- Buttons -->
                <div class="d-grid mt-4">
                    <button type="submit" class="btn btn-success btn-lg">Login</button>
                </div>

                <!-- Terms -->
                <p class="text-muted mt-4 small text-center">
                    By logging in, I accept the 
                    <a href="#">Terms & Conditions</a> and 
                    <a href="#">Privacy Policy</a>.
                </p>
            </form>
        </div>
    </div>
</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
