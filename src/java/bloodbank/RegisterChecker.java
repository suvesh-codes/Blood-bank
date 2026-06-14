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
@WebServlet(name = "RegisterChecker", urlPatterns = {"/RegisterChecker"})
public class RegisterChecker extends HttpServlet {

   @Override
   public void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        response.sendRedirect("donorPage.jsp");
   }
        
   @Override
    public void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        
        String name = request.getParameter("name");
        String dob = request.getParameter("dob");
        String blood = request.getParameter("blood");
        String phone = request.getParameter("phone");
        String email = request.getParameter("email");
        String city = request.getParameter("city");
        String lastdonation = request.getParameter("lastdonation");
        String medical = request.getParameter("medical");
        String consent = request.getParameter("consent");
        
        
        HttpSession session = request.getSession();
        
         if (name.isEmpty() || dob.isEmpty() || blood.isEmpty() || phone.isEmpty() ||
            email.isEmpty() || city.isEmpty() || lastdonation.isEmpty() || medical.isEmpty()) {

            session.setAttribute("errorMessage", "All fields are required! Please fill in every detail.");
            response.sendRedirect("donorPage.jsp");
        } 
        else {
        
        session.setAttribute("name", name);
        session.setAttribute("dob", dob);
        session.setAttribute("blood", blood);
        session.setAttribute("phone", phone);
        session.setAttribute("email", email);
        session.setAttribute("city", city);
        session.setAttribute("lastdonation", lastdonation);
        session.setAttribute("medical", medical);
        session.setAttribute("consent", consent);
        
        session.removeAttribute("errorMessage");
        response.sendRedirect("donorDisplay.jsp");
         }
    }
}

