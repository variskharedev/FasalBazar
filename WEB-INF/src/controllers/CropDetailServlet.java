package controllers;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.*;
import java.util.*;
import models.*;
public class CropDetailServlet extends HttpServlet{
	public void doGet(HttpServletRequest request,HttpServletResponse response)throws IOException,ServletException{
		HttpSession session = request.getSession();
		Commodity commodities = new Commodity(); 

		Integer commodityId = Integer.parseInt(request.getParameter("commodity_id"));
		System.out.println(commodityId);
		ArrayList<Commodity> irt = commodities.buyCommodity(commodityId);
		if(session.getAttribute("crop_detail")!=null){
			session.removeAttribute("crop_detail");
			session.setAttribute("crop_detail",irt);
		
		}else{
			session.setAttribute("crop_detail",irt);
		}
		request.getRequestDispatcher("crop_detail.jsp").forward(request,response);
	}
}