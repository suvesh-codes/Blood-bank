/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package bloodbank;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;


/**
 *
 * @author nagar
 */
@WebServlet(name = "LoginChecker", urlPatterns = {"/LoginChecker"})

public class LoginChecker extends HttpServlet {

    @Override
    public void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        response.sendRedirect("donorPage.jsp");
   }
        
    @Override
    public void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String dob = request.getParameter("dob");
        String blood = request.getParameter("blood");
        String city = request.getParameter("city");

        
        HttpSession session = request.getSession();
        
        
        
        
        

       
        if (username.isEmpty() || password.isEmpty() || dob.isEmpty() || blood.isEmpty() || city.isEmpty()) {
            
            session.setAttribute("errorMessage", "All fields are required!");
           
            response.sendRedirect("receiverPage.jsp");
          
        }

        else{
        session.setAttribute("username", username);
        session.setAttribute("password", password);
        session.setAttribute("dob", dob);
        session.setAttribute("blood", blood);
        session.setAttribute("city", city);

        
        session.removeAttribute("errorMessage");
        response.sendRedirect("receiverWelcome.jsp");
        }
    }

    
}


