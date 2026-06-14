<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Receiver Login | Blood Bank</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: Arial, sans-serif;
        }

        body {
            background: #f2f2f2;
        }

        /* ===== HEADER ===== */
        header {
            background: #b71c1c;
            padding: 15px 30px;
            color: white;
        }

        header h2 {
            display: inline;
        }

        nav {
            float: right;
        }

        nav a {
            color: white;
            text-decoration: none;
            margin-left: 20px;
            font-size: 14px;
        }

        nav a:hover {
            text-decoration: underline;
        }

        /* ===== MAIN ===== */
        main {
            padding: 30px 15px;
        }

        .login-box {
            max-width: 600px;
            background: white;
            margin: auto;
            padding: 25px;
            border-radius: 6px;
            border: 1px solid #ccc;
        }

        .login-box h1 {
            text-align: center;
            margin-bottom: 10px;
            color: #b71c1c;
        }

        .login-box p {
            text-align: center;
            margin-bottom: 20px;
            color: #555;
            font-size: 14px;
        }

        label {
            font-size: 14px;
            font-weight: bold;
            display: block;
            margin-bottom: 5px;
            color: #333;
        }

        input {
            width: 100%;
            padding: 10px;
            margin-bottom: 15px;
            border: 1px solid #aaa;
            border-radius: 4px;
            font-size: 14px;
        }

        button {
            width: 100%;
            padding: 12px;
            background: #b71c1c;
            color: white;
            border: none;
            font-size: 15px;
            cursor: pointer;
        }

        button:hover {
            background: #9c1a1a;
        }

        .back-link {
            text-align: center;
            display: block;
            margin-top: 15px;
            color: #b71c1c;
            text-decoration: none;
            font-weight: bold;
        }

        .error {
            background: #ffe6e6;
            color: #b71c1c;
            padding: 10px;
            margin-bottom: 15px;
            border: 1px solid #b71c1c;
            text-align: center;
        }

        @media (max-width: 600px) {
            nav {
                float: none;
                margin-top: 10px;
            }
        }
    </style>
</head>

<body>

<header>
    <h2>Blood Bank</h2>
    <nav>
        <a href="index.jsp">Home</a>
        <a href="donorPage.jsp">Donor</a>
        <a href="receiverPage.jsp">Receiver</a>
    </nav>
</header>

<main>
    <div class="login-box">
        <h1>Receiver Login</h1>
        <p>Login to request blood quickly</p>

        <%
            String error = (String) session.getAttribute("errorMessage");
            if (error != null) {
        %>
            <div class="error"><%= error %></div>
        <%
            session.removeAttribute("errorMessage");
            }
        %>

        <form action="LoginChecker" method="post">
            <label>Username</label>
            <input type="text" name="username" required>

            <label>Password</label>
            <input type="password" name="password" required>

            <label>Date of Birth</label>
            <input type="date" name="dob">

            <label>Blood Group</label>
            <input type="text" name="blood" placeholder="A+, O-">

            <label>Email</label>
            <input type="email" name="email">

            <label>City</label>
            <input type="text" name="city">

            <button type="submit">Login</button>
            <a href="index.jsp" class="back-link">← Back to Home</a>
        </form>
    </div>
</main>

</body>
</html>
