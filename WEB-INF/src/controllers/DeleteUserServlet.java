package controllers;

import javax.servlet.*;
import javax.servlet.http.*;
import java.util.*;
import models.*;
import java.io.*;
import java.sql.*;


public class DeleteUserServlet extends HttpServlet{
	
	public void doGet(HttpServletRequest request,HttpServletResponse response) throws IOException,ServletException{
		
		HttpSession session = request.getSession();

			Cart cart = new Cart();
			User user = new User();
			Integer userId = Integer.parseInt(request.getParameter("user_id"));
			String email = user.getUserEmail(userId);

			ArrayList<Integer> cartsIds = cart.getAllCartIds(userId);
			if(cartsIds!=null){
				CartItem cartItem = new CartItem();
			cartItem.deleteCartIds(cartsIds);
			cart.deleteCarts(userId);
			
			}
						ShippingAddress shippingAddress = new ShippingAddress();
						shippingAddress.deleteUserId(userId);
						
			Order order = new Order();
			order.deleteOrders(userId);
			user.deleteByUserId(userId);

			String realPath = getServletContext().getRealPath("/WEB-INF/uploads/"+email);

			File f = new File(realPath);


		
	

		

		

		
		response.getWriter().write("yes");
	}
}