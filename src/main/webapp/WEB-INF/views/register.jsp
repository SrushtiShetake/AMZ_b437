
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>AMZ | Create Account</title>

<link rel="stylesheet"
    href="${pageContext.request.contextPath}/style.css">

</head>

<body>

    <!-- Registration Message -->
    <h3 class="success-message">${msg}</h3>

    <!-- Header -->
    <header class="main-header">

        <div class="logo">

            <a href="${pageContext.request.contextPath}/">

                <span class="amz">AMZ</span>

                <span class="shopping">
                    Online Shopping
                </span>

            </a>

        </div>

        <nav>

            <a href="${pageContext.request.contextPath}/">
                Home
            </a>

            <a href="${pageContext.request.contextPath}/login">
                Login
            </a>

        </nav>

    </header>

    <!-- Registration Section -->
    <div class="page-container">

        <div class="register-card">

            <div class="card-heading">

                <h1>Create Account</h1>

                <p>
                    Join AMZ and start shopping today!
                </p>

            </div>

            <form action="${pageContext.request.contextPath}/register-customer"
                  method="post">

                <div class="form-grid">

                    <!-- Full Name -->
                    <div class="form-group">

                        <label>Full Name *</label>

                        <input type="text"
                               name="name"
                               placeholder="Enter your full name"
                               required>

                    </div>

                    <!-- Email -->
                    <div class="form-group">

                        <label>Email Address *</label>

                        <input type="email"
                               name="email"
                               placeholder="Enter your email"
                               required>

                    </div>

                    <!-- Mobile -->
                    <div class="form-group">

                        <label>Mobile Number *</label>

                        <input type="tel"
                               name="mobile"
                               placeholder="Enter mobile number"
                               required>

                    </div>

                    <!-- Username -->
                    <div class="form-group">

                        <label>Username *</label>

                        <input type="text"
                               name="username"
                               placeholder="Choose username"
                               required>

                    </div>

                    <!-- Address -->
                    <div class="form-group full-width">

                        <label>Address *</label>

                        <textarea name="address"
                                  placeholder="Enter your complete address"
                                  required></textarea>

                    </div>

                    <!-- Password -->
                    <div class="form-group">

                        <label>Password *</label>

                        <input type="password"
                               name="password"
                               placeholder="Create password"
                               minlength="6"
                               required>

                    </div>

                    <!-- Confirm Password -->
                    <div class="form-group">

                        <label>Confirm Password *</label>

                        <input type="password"
                               name="confirmPassword"
                               placeholder="Confirm your password"
                               minlength="6"
                               required>

                    </div>

                </div>

                <!-- Terms -->
                <div class="terms">

                    <input type="checkbox"
                           id="terms"
                           name="terms"
                           required>

                    <label for="terms">
                        I agree to the Terms & Conditions
                    </label>

                </div>

                <!-- Submit Button -->
                <button type="submit" class="register-btn">

                    Create Account

                </button>

            </form>

            <!-- Login Link -->
            <div class="login-link">

                Already have an account?

                <a href="${pageContext.request.contextPath}/login">
                    Login Here
                </a>

            </div>

        </div>

    </div>

</body>
</html>
