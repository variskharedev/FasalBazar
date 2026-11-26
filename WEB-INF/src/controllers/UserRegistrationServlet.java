package controllers;

import javax.servlet.http.*;
import javax.servlet.*;
import java.io.*;
import models.*;
import java.util.regex.*;

public class UserRegistrationServlet extends HttpServlet{
	public void doGet(HttpServletRequest request,HttpServletResponse response) throws IOException,ServletException{
		///session maintenance/////////////////////////////////////////
		
		HttpSession session = request.getSession();


		//getting paramerter/////////////////////////////////////////////

		String fullName = request.getParameter("txt_fn1")+" "+request.getParameter("txt_ln1");
		String contact = request.getParameter("txt_mn1");
		//String aadharNumber = request.getParameter("txt_an1");
		String email = request.getParameter("txt_ea1");
		String password = request.getParameter("txt_p1");
		String confirmPassword = request.getParameter("txt_cp1");
		String error_msg = null;

		boolean flag = true;
		error_msg = "";
		
		//userName validation/////////////////////////////////////////////
		if(!Pattern.matches("[0-9]",contact)){
			if(contact.length()<10||contact.length()>12){
				error_msg = error_msg + " Please provide valid mobile number. ";
				flag = false;
			}
		}

		if(password.length()<8){
			error_msg = error_msg + " Password length should be greater than 8.";
			flag = false;
		}else if(!Pattern.matches("^(?=.*[0-9])(?=.*[a-zA-Z])([a-zA-Z0-9]+)$",password)){
			error_msg = error_msg + " Please sure to have atleast one number and one charachter in your password. ";
				flag = false;
			}
		
			if(password.equals(confirmPassword)&&flag==true){
				User user = new User(fullName,contact,email,password);
				if(user.registerConsumer()){
					String realPath = getServletContext().getRealPath("/WEB-INF/uploads");
					System.out.println("#########"+realPath);
					File file = new File(realPath,email);
					

					boolean var = file.mkdirs();
				}else{
					error_msg =error_msg +"not register....";
				}
			}else{
				error_msg =error_msg + "password not match..."; 
			}

			if(error_msg==""){
			String success_msg = "Registered successfully";			
			request.setAttribute("success_msg",success_msg);
			
		}
		else{
			request.setAttribute("error_msg",error_msg);
			}
			
		request.getRequestDispatcher("index.jsp").forward(request,response);
	}
}