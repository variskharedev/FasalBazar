package controllers;
import javax.servlet.*;
import javax.servlet.http.*;
import models.*;
import java.io.*;

public class UpdateCityServlet extends HttpServlet{
	public void doGet(HttpServletRequest request,HttpServletResponse response) throws IOException,ServletException{
		HttpSession session = request.getSession();
		User user = (User)session.getAttribute("user");
		String result = "no";
		if(user!=null){
		Integer cityId = Integer.parseInt(request.getParameter("city_id"));
		
		if(user.updateCity(cityId)){
			result = "yes";

			City city = new City();
			user.setCity(city.getCityStateById(cityId));
			response.getWriter().write(result);
		}
		}
		
		
		}
}