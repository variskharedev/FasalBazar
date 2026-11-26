package controllers;

import javax.servlet.*;
import javax.servlet.http.*;
import java.util.*;
import models.*;
import java.io.*;
import java.sql.*;


public class DeleteFarmerCropServlet extends HttpServlet{
	
	public void doGet(HttpServletRequest request,HttpServletResponse response) throws IOException,ServletException{
		
		HttpSession session = request.getSession();
		User user = new User();
		
		CartItem cartItem = new CartItem();		
		CommodityPics commodityPics = new CommodityPics();
		Cart cart = new Cart();
		ShippingAddress shippingAddress = new ShippingAddress();
		Commodity commodity = new Commodity();
		
		Integer commodityId = Integer.parseInt(request.getParameter("commodity_id"));

		ArrayList<Integer> cartIds = cartItem.getAllCartId(commodityId);
		
		
		String picPath = commodityPics.getCommodityPicByCommodity(commodityId);

	

		cartItem.deleteCommodity(commodityId);
		if(cartIds.size()>0){
		cart.deleteCartId(cartIds);
		}
		Integer userId = shippingAddress.getUserId(commodityId);
		String email = user.getUserEmail(userId);
		int count = email.length();
		String path = picPath.substring(35+count);


		
		shippingAddress.deleteShippingAddress(commodityId);
		if(userId>0){
		Order order = new Order();
			order.deleteOrders(userId);
			
		}
		commodityPics.deleteCommodityPic(commodityId);
		commodity.deleteCommodityById(commodityId);

		String realPath = getServletContext().getRealPath("/WEB-INF/uploads/"+email+path);


			
		

		
		response.getWriter().write("yes");
	}
}