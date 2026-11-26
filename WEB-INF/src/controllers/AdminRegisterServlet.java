package controllers;

import javax.servlet.http.*;
import javax.servlet.*;
import java.io.*;
import models.*;
import java.util.regex.*;

public class AdminRegisterServlet extends HttpServlet{
	public void doGet(HttpServletRequest request,HttpServletResponse response) throws IOException,ServletException{
		///session maintenance/////////////////////////////////////////
		
		String nextPage="admin/index.jsp";

		String userName = request.getParameter("user_name");
		String password = request.getParameter("password");
		String rePassword = request.getParameter("re_password");
		String email = request.getParameter("email");
		String contact = request.getParameter("contact");
		String aadharNumber = request.getParameter("aadhar_number");
		UserType userType = new UserType(3);

		User user = new User(userName,contact,email,password,aadharNumber,userType);
			user.registerAdmin();
			
		request.getRequestDispatcher(nextPage).forward(request,response);
	}
}