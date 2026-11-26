package controllers;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.*;
import java.util.*;
import models.*;
public class PlaceAllOrdersServlet extends HttpServlet{
	public void doPost(HttpServletRequest request,HttpServletResponse response)throws IOException,ServletException{
		HttpSession session = request.getSession();
		String nextPage="buycrop.jsp";
		User user = (User)session.getAttribute("user");
		ArrayList carts = (ArrayList<Cart>)session.getAttribute("carts");

		Integer pincode = Integer.parseInt(request.getParameter("pincode"));
		Integer houseNo = Integer.parseInt(request.getParameter("house_no"));
		City city = user.getCity();
	
		if(city==null){
			session.setAttribute("msg","Complete Your Profile First");
			request.getRequestDispatcher("profiledetail.jsp").forward(request,response);

		}else{
			if(session.getAttribute("msg")!=null){
			session.removeAttribute("msg");
			
			}
		
			String street = request.getParameter("street");
			Integer userId = user.getUserId();
			int orderKey = Order.placeOrder(userId);
			
			
			System.out.println(orderKey);
			
			int[] quantities = new int[100];
			int i=0;
			for(;;i++){
				String check = request.getParameter("card_"+i+"_quantity");
				if(check!=null){
					quantities[i] = Integer.parseInt(check);
				}
				else{
					break;
				}
			}

			int[] sellers = new int[100];
					int k=0;
					for(;;k++){
						String check = request.getParameter("card_"+k+"_seller");
						if(check!=null){
							sellers[k] = Integer.parseInt(check);
						}
						else{
							break;
						}
					}		


			int[] mrps = new int[100];
					k=0;
					for(;;k++){
						String check = request.getParameter("card_"+k+"_mrp");
						System.out.println(check+" is mrp of "+k);
						if(check!=null){
							mrps[k] = Integer.parseInt(check);
						}
						else{
							break;
						}
					}		

			int[] commodityIds = new int[100];
			int count = 0;

			Cart cart = null;
			Iterator<Cart> itr = carts.iterator();
			while(itr.hasNext()){
				cart = itr.next(); 
				commodityIds[count++] = cart.getCartItem().getCommodity().getCommodityId();
			}
			if(ShippingAddress.placeOrderInBulk(pincode,houseNo,user.getCity().getCityId(),street,userId,orderKey,commodityIds,quantities,sellers,mrps,--i)){
				nextPage = "orderplacedsuccessfull.jsp";
			}
			
		}
		request.getRequestDispatcher(nextPage).forward(request,response);
		
	}
}