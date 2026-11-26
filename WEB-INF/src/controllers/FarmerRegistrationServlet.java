package controllers;

import javax.servlet.http.*;
import javax.servlet.*;
import java.io.*;
import models.*;
import java.util.regex.*;

public class FarmerRegistrationServlet extends HttpServlet{
	public void doGet(HttpServletRequest request,HttpServletResponse response) throws IOException,ServletException{
		///session maintanance/////////////////////////////////////////
		
		HttpSession session = request.getSession();


		//getting paramerter/////////////////////////////////////////////

		String fullName = request.getParameter("txt_fn")+" "+request.getParameter("txt_ln");
		String contact = request.getParameter("txt_mn");
		String aadharNumber = request.getParameter("txt_an");
		String email = request.getParameter("txt_ea");
		//String state = request.getParameter("txt_s");
		//String city = request.getParameter("txt_c");
		String password = request.getParameter("txt_p");
		//Integer nicNumber = Integer.parseInt(request.getParameter("txt_num"));
		String confirmPassword = request.getParameter("txt_cp");

		String error_msg = null;
		
		UserType userType = new UserType(2);
		//Integer userType =	Integer.parseInt(request.getParameter("optradio"));
		System.out.println("farmer bhai...");
		//validation/////////////////////////////////////////////////////
		boolean flag = true;
		error_msg = "";
		
		//userName validation/////////////////////////////////////////////
		if(!Pattern.matches("[0-9]",contact)){
			if(contact.length()<10||contact.length()>12){
				error_msg = error_msg + " Please provide valid mobile number. ";
				flag = false;
			}
		}

		if(aadharNumber.length()!=12){
			error_msg = error_msg + " Please provide valid Addhar number. ";
			flag = false;
		}
		if(password.length()<8){
			error_msg = error_msg + " Your password must be greater than 8.";
			flag = false;
		}else if(!Pattern.matches("^(?=.*[0-9])(?=.*[a-zA-Z])([a-zA-Z0-9]+)$",password)){
			error_msg = error_msg + " Please sure to have atleast one number and one charachter in your password. ";
				flag = false;
			}
		
			//error_msg = "Registration Failed! Register Again With Appropriate Nic Id";
			//System.out.println(userType);
			
		if(password.equals(confirmPassword)&&flag==true){
			Integer nicNumber = Integer.parseInt(request.getParameter("txt_num"));
			if(Mandi.checkNicId(nicNumber)){
				Mandi mandi = new Mandi(nicNumber);
				User user = new User(fullName,contact,email,password,aadharNumber,mandi,userType);
				if(user.registerFarmer()){
	
					String realPath = getServletContext().getRealPath("/WEB-INF/uploads");
					File file = new File(realPath,email);
				

				boolean var = file.mkdirs();
				

				}else{
					error_msg =error_msg + "not register...";
				}

			}
			else{
				//
				error_msg =error_msg + "Registration Failed! Register Again With Appropriate Mandi Id";
			}

		}else{
			if(flag){
			error_msg = "password not match...";
			}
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