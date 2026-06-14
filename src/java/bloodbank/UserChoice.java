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
@WebServlet(name = "UserChoiceSerevlet", urlPatterns = {"/UserChoice"})
public class UserChoice extends HttpServlet 
{
    @Override
    public void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
      
        String userType = request.getParameter("userType");
        

        
        if(userType != null) {
            
            HttpSession session = request.getSession(true);
            session.setAttribute("userType", userType);
            
            if(userType.equals("donor")) {
             
                response.sendRedirect("donorPage.jsp");
                
            } else if(userType.equals("receiver")) {
          
                response.sendRedirect("receiverPage.jsp");
            }
        } else {
          
            response.sendRedirect("index.jsp");
        }
    }
    
    @Override
    public void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        doPost(request, response);
    }
            
}
