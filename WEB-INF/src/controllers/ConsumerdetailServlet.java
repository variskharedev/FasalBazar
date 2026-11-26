package controllers;

import javax.servlet.http.*;
import javax.servlet.*;
import java.io.*;
import models.*;
import java.util.*;

public class ConsumerdetailServlet extends HttpServlet{
	public void doGet(HttpServletRequest request,HttpServletResponse response) throws IOException,ServletException{
		HttpSession session = request.getSession();		
		String nextPage="admin/userProfile.jsp";

		Integer userId = Integer.parseInt(request.getParameter("userId"));
		
		User user = User.getUserInfo(userId);

		
			
			session.setAttribute("userconsumer",user);
			
		ArrayList<ShippingAddress> sa = ShippingAddress.getUserOrders(user.getUserId());
		
		session.setAttribute("shippingAdd",sa);

		
			
		request.getRequestDispatcher(nextPage).forward(request,response);
	}
}