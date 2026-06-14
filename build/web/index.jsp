<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Blood Donation Portal</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: Arial, Helvetica, sans-serif;
        }

        body {
            min-height: 100vh;
            background: #f4f6fb;
            display: flex;
            flex-direction: column;
        }

        /* ===== HEADER ===== */
        header {
            background: #ffffff;
            padding: 16px 50px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-bottom: 1px solid #e0e0e0;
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

        /* ===== MAIN ===== */
        main {
            flex: 1;
            padding: 60px 20px;
            max-width: 1100px;
            margin: auto;
        }

        .intro {
            text-align: center;
            margin-bottom: 50px;
        }

        .intro h1 {
            font-size: 40px;
            color: #222;
            margin-bottom: 15px;
        }

        .intro h1 span {
            color: #b71c1c;
        }

        .intro p {
            font-size: 17px;
            color: #555;
            max-width: 700px;
            margin: auto;
            line-height: 1.7;
        }

        /* ===== ROLE CARDS ===== */
        .roles {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
            gap: 40px;
            margin-top: 50px;
        }

        .role-card {
            background: #ffffff;
            border-radius: 18px;
            padding: 35px;
            text-align: center;
            box-shadow: 0 10px 30px rgba(0,0,0,0.12);
            cursor: pointer;
            transition: 0.3s;
        }

        .role-card:hover {
            transform: translateY(-6px);
        }

        .role-icon {
            width: 70px;
            height: 70px;
            margin: auto;
            border-radius: 50%;
            background: #ffecec;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 30px;
            color: #b71c1c;
            margin-bottom: 20px;
        }

        .role-card h3 {
            font-size: 22px;
            margin-bottom: 10px;
            color: #333;
        }

        .role-card p {
            font-size: 15px;
            color: #666;
            line-height: 1.6;
        }

        .role-btn {
            margin-top: 20px;
            padding: 12px 26px;
            border: none;
            border-radius: 25px;
            background: #b71c1c;
            color: #fff;
            font-size: 15px;
            cursor: pointer;
        }

        .role-btn:hover {
            background: #9a1414;
        }

        /* ===== FOOTER ===== */
        footer {
            text-align: center;
            padding: 15px;
            font-size: 14px;
            color: #777;
        }

        form {
            display: none;
        }

        @media (max-width: 600px) {
            .intro h1 {
                font-size: 32px;
            }
        }
    </style>

    <script>
        function submitChoice(type) {
            document.getElementById("userType").value = type;
            document.getElementById("choiceForm").submit();
        }
    </script>
</head>

<body>

<header>
    <div class="logo">Blood Donation Portal</div>
    <nav>
        <a href="index.jsp">Home</a>
        <a href="donorPage.jsp">Donor</a>
        <a href="receiverPage.jsp">Receiver</a>
    </nav>
</header>

<main>
    <div class="intro">
        <h1>Donate Blood,<span> Save Lives</span></h1>
        <p>
            This portal helps connect voluntary blood donors with patients
            in need. Fast access, secure information, and easy communication
            during emergencies.
        </p>
    </div>

    <div class="roles">
        <div class="role-card" onclick="submitChoice('donor')">
            <div class="role-icon">❤</div>
            <h3>Donor</h3>
            <p>
                Register as a blood donor and help patients in need
                by donating blood at the right time.
            </p>
            <button class="role-btn">Register as Donor</button>
        </div>

        <div class="role-card" onclick="submitChoice('receiver')">
            <div class="role-icon">🩸</div>
            <h3>Receiver</h3>
            <p>
                Request blood easily and get connected with available
                donors nearby in emergency situations.
            </p>
            <button class="role-btn">Request Blood</button>
        </div>
    </div>

    <form id="choiceForm" action="UserChoice" method="post">
        <input type="hidden" name="userType" id="userType">
    </form>
</main>

<footer>
    © 2025 Blood Donation Portal | Save Lives Together
</footer>

</body>
</html>
