<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>Login - Jewelry Workshop Management System</title>

<link rel="stylesheet" href="css/style.css">

<style>

.login-page {
    min-height: 100vh;
    background: linear-gradient(135deg, #101827, #24334d);
    display: flex;
    align-items: center;
    justify-content: center;
    padding: 25px;
}

.login-container {
    width: 900px;
    max-width: 100%;
    background: white;
    border-radius: 18px;
    overflow: hidden;
    display: grid;
    grid-template-columns: 1fr 1fr;
    box-shadow: 0 18px 45px rgba(0, 0, 0, 0.3);
}

.login-banner {
    background: linear-gradient(145deg, #1b263b, #30415d);
    color: white;
    padding: 55px 45px;
    display: flex;
    flex-direction: column;
    justify-content: center;
}

.logo-circle {
    width: 76px;
    height: 76px;
    background: #d4af37;
    color: white;
    border-radius: 50%;
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 31px;
    font-weight: bold;
    margin-bottom: 25px;
}

.login-banner h1 {
    font-size: 30px;
    line-height: 1.3;
    margin-bottom: 18px;
}

.login-banner p {
    color: #d8deea;
    line-height: 1.7;
    font-size: 15px;
}

.login-form-section {
    padding: 55px 45px;
}

.login-form-section h2 {
    color: #1b263b;
    margin-bottom: 8px;
    font-size: 28px;
}

.login-subtitle {
    color: #777;
    margin-bottom: 30px;
}

.login-input-group {
    margin-bottom: 20px;
}

.login-input-group label {
    display: block;
    margin-bottom: 8px;
    color: #1b263b;
    font-weight: 600;
}

.login-input-group input {
    width: 100%;
    padding: 13px 14px;
    border: 1px solid #cdd3dc;
    border-radius: 7px;
    font-size: 15px;
    outline: none;
}

.login-input-group input:focus {
    border-color: #d4af37;
    box-shadow: 0 0 0 3px rgba(212, 175, 55, 0.15);
}

.login-button {
    width: 100%;
    padding: 13px;
    background: #d4af37;
    color: white;
    border: none;
    border-radius: 7px;
    font-size: 16px;
    font-weight: bold;
    cursor: pointer;
}

.login-button:hover {
    background: #b8860b;
}

.error-message {
    background: #ffe8e8;
    color: #b00020;
    padding: 11px;
    border: 1px solid #ffc1c1;
    border-radius: 6px;
    text-align: center;
    margin-bottom: 20px;
}

.login-footer {
    text-align: center;
    margin-top: 25px;
    color: #888;
    font-size: 13px;
}

@media (max-width: 750px) {

    .login-container {
        grid-template-columns: 1fr;
    }

    .login-banner {
        padding: 35px 30px;
    }

    .login-form-section {
        padding: 35px 30px;
    }
}

</style>

</head>

<body>

<div class="login-page">

    <div class="login-container">

        <div class="login-banner">

            <div class="logo-circle">
                JW
            </div>

            <h1>
                Jewelry Workshop Management System
            </h1>

            <p>
                Manage customers, jewelry orders, payments and workshop
                records securely from one place.
            </p>

        </div>

        <div class="login-form-section">

            <h2>Admin Login</h2>

            <p class="login-subtitle">
                Enter your credentials to access the dashboard.
            </p>

            <%
                String error = request.getParameter("error");

                if (error != null) {
            %>

            <div class="error-message">
                Invalid username or password.
            </div>

            <%
                }
            %>

            <form action="login" method="post">

                <div class="login-input-group">

                    <label>Username</label>

                    <input type="text"
                           name="username"
                           placeholder="Enter username"
                           autocomplete="username"
                           required>

                </div>

                <div class="login-input-group">

                    <label>Password</label>

                    <input type="password"
                           name="password"
                           placeholder="Enter password"
                           autocomplete="current-password"
                           required>

                </div>

                <button type="submit" class="login-button">
                    Login
                </button>

            </form>

            <div class="login-footer">
                Jewelry Workshop Management System
            </div>

        </div>

    </div>

</div>

</body>
</html>