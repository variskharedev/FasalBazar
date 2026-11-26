package controllers;

import javax.servlet.*;
import javax.servlet.http.*;
import java.util.*;
import models.*;
import java.io.*;
import java.sql.*;


public class DeleteFarmerServlet extends HttpServlet{
	
	public void doGet(HttpServletRequest request,HttpServletResponse response) throws IOException,ServletException{
		
		HttpSession session = request.getSession();

		
			Commodity commodity = new Commodity();
			CommodityPics commodityPics = new CommodityPics();
			User user = new User();
			Integer userId = Integer.parseInt(request.getParameter("user_id"));
						String email = user.getUserEmail(userId);


			ArrayList<Integer> commodities = commodity.getAllCommodityIds(userId);

			ShippingAddress shippingAddress = new ShippingAddress();
			shippingAddress.deleteSellerId(userId);
			commodityPics.deletePics(commodities);
			commodity.deleteCommodityIds(userId);
			user.deleteByUserId(userId);
			String realPath = getServletContext().getRealPath("/WEB-INF/uploads/"+email);

			File f = new File(realPath);
			f.delete();




		
	

		

		

		
		response.getWriter().write("yes");
	}
}