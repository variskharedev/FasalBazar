package controllers;

import javax.servlet.*;
import javax.servlet.http.*;
import java.util.*;
import models.*;
import java.io.*;


public class SaveCityServlet extends HttpServlet{
	public void doGet(HttpServletRequest request,HttpServletResponse response) throws IOException,ServletException{
		
		HttpSession session = request.getSession();

		String city = request.getParameter("city");

		User user = (User)session.getAttribute("user");
		
		
		City cities = new City(city);
		user.setCity(cities);
		session.setAttribute("user",user);

		
		response.getWriter().write("y");
	}
}