<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Donor Registration | Blood Bank</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: "Segoe UI", Arial, sans-serif;
        }

        body {
            min-height: 100vh;
            background: #f2f4f8;
            display: flex;
        }

        /* ===== LEFT PANEL ===== */
        .left-panel {
            width: 35%;
            background: linear-gradient(180deg, #b71c1c, #d32f2f);
            color: #fff;
            padding: 60px 40px;
            display: flex;
            flex-direction: column;
            justify-content: center;
        }

        .left-panel h1 {
            font-size: 36px;
            margin-bottom: 20px;
        }

        .left-panel p {
            font-size: 16px;
            line-height: 1.6;
            margin-bottom: 25px;
        }

        .left-panel ul {
            list-style: none;
        }

        .left-panel li {
            margin-bottom: 12px;
            font-size: 15px;
        }

        .left-panel li::before {
            content: "✔ ";
            font-weight: bold;
        }

        /* ===== RIGHT PANEL ===== */
        .right-panel {
            width: 65%;
            background: #ffffff;
            padding: 50px 60px;
        }

        .top-nav {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
        }

        .logo {
            font-size: 22px;
            font-weight: bold;
            color: #b71c1c;
        }

        nav a {
            margin-left: 25px;
            text-decoration: none;
            color: #444;
            font-size: 15px;
        }

        nav a:hover {
            color: #b71c1c;
        }

        h2 {
            margin-bottom: 10px;
            color: #333;
        }

        .subtitle {
            margin-bottom: 30px;
            color: #666;
            font-size: 14px;
        }

        .row {
            display: flex;
            gap: 20px;
        }

        .input-group {
            flex: 1;
            margin-bottom: 18px;
        }

        .input-group label {
            display: block;
            font-size: 14px;
            font-weight: 600;
            margin-bottom: 6px;
            color: #444;
        }

        .input-group input,
        .input-group textarea {
            width: 100%;
            padding: 12px;
            border-radius: 6px;
            border: 1px solid #ccc;
            font-size: 14px;
        }

        .input-group textarea {
            resize: none;
        }

        .input-group input:focus,
        .input-group textarea:focus {
            outline: none;
            border-color: #b71c1c;
        }

        button {
            width: 100%;
            padding: 14px;
            border: none;
            border-radius: 6px;
            background: #b71c1c;
            color: #fff;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            margin-top: 10px;
        }

        button:hover {
            background: #981515;
        }

        .error {
            background: #ffe5e5;
            color: #b71c1c;
            padding: 10px;
            border-radius: 6px;
            text-align: center;
            margin-bottom: 15px;
        }

        .back-link {
            display: inline-block;
            margin-top: 18px;
            text-decoration: none;
            color: #b71c1c;
            font-weight: 600;
        }

        /* ===== RESPONSIVE ===== */
        @media (max-width: 900px) {
            body {
                flex-direction: column;
            }

            .left-panel,
            .right-panel {
                width: 100%;
            }

            .row {
                flex-direction: column;
            }
        }
    </style>
</head>

<body>

<!-- LEFT INFO -->
<div class="left-panel">
    <h1>Donate Blood</h1>
    <p>
        Your single donation can save up to three lives.
        Join our blood donor network and help people in emergencies.
    </p>

    <ul>
        <li>Fast & secure registration</li>
        <li>Verified donor system</li>
        <li>Emergency notifications</li>
        <li>Community support</li>
    </ul>
</div>

<!-- RIGHT FORM -->
<div class="right-panel">

    <div class="top-nav">
        <div class="logo">Blood Bank</div>
        <nav>
            <a href="index.jsp">Home</a>
            <a href="donorPage.jsp">Donor</a>
            <a href="receiverPage.jsp">Receiver</a>
        </nav>
    </div>

    <h2>Donor Registration</h2>
    <div class="subtitle">Please fill in the details carefully</div>

    <%
        String error = (String) session.getAttribute("errorMessage");
        if (error != null) {
    %>
        <div class="error"><%= error %></div>
    <%
        session.removeAttribute("errorMessage");
        }
    %>

    <form action="RegisterChecker" method="post">

        <div class="input-group">
            <label>Full Name</label>
            <input type="text" name="name" required>
        </div>

        <div class="row">
            <div class="input-group">
                <label>Date of Birth</label>
                <input type="date" name="dob">
            </div>

            <div class="input-group">
                <label>Blood Group</label>
                <input type="text" name="blood" placeholder="A+, O-" required>
            </div>
        </div>

        <div class="row">
            <div class="input-group">
                <label>Phone Number</label>
                <input type="text" name="phone">
            </div>

            <div class="input-group">
                <label>Email</label>
                <input type="email" name="email">
            </div>
        </div>

        <div class="input-group">
            <label>City</label>
            <input type="text" name="city">
        </div>

        <div class="input-group">
            <label>Last Donation Date</label>
            <input type="date" name="lastdonation">
        </div>

        <div class="input-group">
            <label>Medical Conditions</label>
            <textarea name="medical" rows="3"></textarea>
        </div>

        <button type="submit">Register as Donor</button>
        <a href="index.jsp" class="back-link">← Back to Home</a>
    </form>

</div>

</body>
</html>
