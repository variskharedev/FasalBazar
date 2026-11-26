package controllers;

import javax.servlet.http.*;
import javax.servlet.*;
import java.io.*;
import models.*;
import java.util.*;

public class AdminLoginServlet extends HttpServlet{
	public void doGet(HttpServletRequest request,HttpServletResponse response) throws IOException,ServletException{
		HttpSession session = request.getSession();		
		String nextPage="admin/admindashboard.jsp";

		String password = request.getParameter("password");
		String contact = request.getParameter("contact");
		UserType userType = new UserType(3);

		User user = new User();
			user.adminLogin(contact,password,userType);
			session.setAttribute("userAdmin",user);
		ArrayList<User> farmerUser = user.getAllFarmers();
		ArrayList<User> consumerUser = user.getAllUsers();

			session.setAttribute("farmer",farmerUser);
			session.setAttribute("consumer",consumerUser);

			
		request.getRequestDispatcher(nextPage).forward(request,response);
	}
}