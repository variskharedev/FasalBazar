package controllers;

import javax.servlet.http.*;
import javax.servlet.*;
import java.io.*;
import models.*;
import java.util.*;

public class FarmerdetailServlet extends HttpServlet{
	public void doGet(HttpServletRequest request,HttpServletResponse response) throws IOException,ServletException{
		HttpSession session = request.getSession();		
		String nextPage="admin/farmerProfile.jsp";

		Integer userId = Integer.parseInt(request.getParameter("userId"));
		
		User user = User.getUserInfo(userId);

		
			Commodity commodity = new Commodity();
			session.setAttribute("userfarmer",user);
			ArrayList<Commodity> commodities = commodity.getCommodityUserId(userId);
			session.setAttribute("commodities",commodities);
		
		ArrayList<ShippingAddress> sa = ShippingAddress.getFarmerOrders(userId);
		session.setAttribute("shippingAddress",sa);

		
			
		request.getRequestDispatcher(nextPage).forward(request,response);
	}
}