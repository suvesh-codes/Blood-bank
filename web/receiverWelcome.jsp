<%-- 
    Document   : receiverWelcome
    Created on : 8 Oct 2025, 11:50:01 pm
    Author     : nagar
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Receiver Details</title>
        <style>
            * {
                margin: 0;
                padding: 0;
                box-sizing: border-box;
            }

            
            .site-header {
                background: linear-gradient(135deg, #00bcd4 0%, #00acc1 100%);
                padding: 1rem 5%;
                box-shadow: 0 2px 10px rgba(0,0,0,0.1);
                position: fixed;
                top: 0;
                left: 0;
                right: 0;
                z-index: 1000;
            }

            .site-nav {
                display: flex;
                justify-content: space-between;
                align-items: center;
                max-width: 1400px;
                margin: 0 auto;
            }
            
            .logo {
                display: flex;
                flex-direction: column;
                align-items: flex-start;
                line-height: 1.1;
            }

            .logo .blood-text {
                font-size: 2rem;
                font-weight: bold;
                color: #003d4d;
                letter-spacing: 1px;
            }

            .logo .donor-text {
                font-size: 2rem;
                font-weight: bold;
                color: #ffffff;
                letter-spacing: 1px;
            }
            
            .nav-links {
                display: flex;
                list-style: none;
                gap: 2.5rem;
                align-items: center;
            }

            .nav-links a {
                text-decoration: none;
                color: #ffffff;
                font-weight: 500;
                transition: all 0.3s;
                position: relative;
                padding: 8px 20px;
                border-radius: 25px;
            }

            .nav-links a:hover {
                background: rgba(255, 255, 255, 0.2);
                transform: translateY(-2px);
            }

            .nav-links a.active {
                background: #003d4d;
                color: #ffffff;
                box-shadow: 0 2px 8px rgba(0, 61, 77, 0.4);
            }

            @media (max-width: 768px) {
                .nav-links {
                    gap: 1rem;
                }
                
                .nav-links a {
                    padding: 6px 15px;
                    font-size: 0.9rem;
                }
                
                .logo .blood-text,
                .logo .donor-text {
                    font-size: 1.5rem;
                }
            }
            
                
            body {
                font-family: Arial;
                background-color: #f4f4f4;
                padding: 20px;
                
            }
            
            
            .page-title {
                text-align: center;
                color: #00bcd4;
                margin-bottom: 30px;
                font-size: 2.5rem;
            }
            
            .container {
                background: white;
                max-width: 600px;
                margin: 110px auto;
                margin-bottom: 20px;
                padding: 40px; 
                border-radius: 8px;
                box-shadow: 0 4px 20px rgba(0,0,0,0.15); 
            }
            h2 {
                color: green;
                text-align: center;
                margin-bottom: 30px; 
                font-size: 1.8rem; 
            }
            p {
                font-size: 16px;
                color: #333;
                margin: 10px 0;
                margin: 0 auto;
                padding: 10px;
                border-radius: 8px;
                background-color: #f9f9f9;
            }
            .success-message {
                color: green;
                font-weight: bold;
                text-align: center;
                margin-top: 20px;
                padding: 15px;
                background-color: #e8f5e9;
                border-left: 4px solid green;
            }
        
            .home-link {
                display: block;
                text-align: center;
                margin-top: 15px; 
                margin-bottom: 40px; 
                color: #00bcd4;
                text-decoration: none;
                font-weight: 500;
                font-size: 1.1rem;
                padding: 10px;
            }

            .home-link:hover {
                text-decoration: underline;
            }
        </style>
    </head>
    <body>
        <header class="site-header">
            <nav class="site-nav">
                <div class="logo">
                    <span class="blood-text">BLOOD</span>
                    <span class="donor-text">DONOR</span>
                </div>
                <ul class="nav-links">
                    <li><a href="index.jsp">Home</a></li>
                    <li><a href="donorPage.jsp">Donor</a></li>
                    <li><a href="receiverPage.jsp" class="active">Receiver</a></li>
                </ul>
            </nav>
        </header>
        
        <div class="container">
            <h2>Login Successful!</h2>
            
            <p><b>Username:</b> <%= session.getAttribute("username") %></p>
            <p><b>Date of Birth:</b> <%= session.getAttribute("dob") %></p>
            <p><b>Blood Group:</b> <%= session.getAttribute("blood") %></p>
            <p><b>City:</b> <%= session.getAttribute("city") %></p>
            
            <p class="success-message">Welcome! You can now have information about blood donors in your city.</p>
        </div>
        
        <a href="logout.jsp" class="home-link">← Sign Out</a>
        
        <script>
            const currentPage = window.location.pathname.split('/').pop();
            
            document.querySelectorAll('.nav-links a').forEach(link => {
                const linkPage = link.getAttribute('href');
                
                link.classList.remove('active');
                
                if (linkPage === currentPage) {
                    link.classList.add('active');
                }
            });
        </script>
    </body>
</html>
