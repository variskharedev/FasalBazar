package controllers;

import javax.servlet.*;
import javax.servlet.http.*;
import java.util.*;
import models.*;
import java.io.*;
import java.sql.*;


public class CropDeleteServlet extends HttpServlet{
	
	public void doGet(HttpServletRequest request,HttpServletResponse response) throws IOException,ServletException{
		
		HttpSession session = request.getSession();
		User user = new User();
		
		CartItem cartItem = new CartItem();		
		CommodityPics commodityPics = new CommodityPics();
		Cart cart = new Cart();
		ShippingAddress shippingAddress = new ShippingAddress();
		Commodity commodity = new Commodity();
		
		Integer commodityId = Integer.parseInt(request.getParameter("commodityId"));

		ArrayList<Integer> cartIds = cartItem.getAllCartId(commodityId);
		
		
		String picPath = commodityPics.getCommodityPicByCommodity(commodityId);

		Integer userId = shippingAddress.getUserId(commodityId);

		boolean flag = cartItem.deleteFarmerCommodity(commodityId);
		System.out.println(flag+"  "+"cartItem");
		if(flag==true){
			
			System.out.println(flag+"  "+"inside");
			flag = shippingAddress.deleteFarmerShipping(commodityId);
			System.out.println(flag+"  "+"shippingAddress");
			if(flag){
			flag = commodityPics.deleteCommodityPic(commodityId);
			flag = commodity.deleteCommodityById(commodityId);
			}
		}
		Boolean f = flag;
		System.out.println(f+"  "+"shippingAddress");
		response.getWriter().write(f.toString());
	}
}