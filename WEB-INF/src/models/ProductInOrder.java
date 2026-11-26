package models;

import java.util.*;
import java.io.*;
import java.sql.*;
import models.*;

public class ProductInOrder{
	private Integer productInOrderId;
	private Order order;
	private Commodity commodity;
	private Integer quantity;
	
	
	//############# constructors ###################//

	// ############### methods ######################//
public static boolean placeOrder(Integer orderId,int[] commodityIds,int[] quantities,int count){

		boolean flag = false;
		Connection con = ConnectionPool.getConnection();

		try{
			for(int i=0;i<=count;i++){
				
			String query = "insert into products_in_order (order_id,commodity_id,quantity) value (?,?,?)";
			PreparedStatement pst = con.prepareStatement(query);
			pst.setInt(1,orderId);
			pst.setInt(2,commodityIds[i]);
			pst.setInt(3,quantities[i]);
			
			int x = pst.executeUpdate();
			if(x==1){
				flag=true;
			}
			else{
				flag = false;
				break;
			}
			}
		con.close();
		}catch(SQLException e){
			e.printStackTrace();
		}

		return flag;
	
	} 


	// ############### getter setter ######################//
	public void setProductInOrderId(Integer productInOrderId){
		this.productInOrderId = productInOrderId;
	}


	public Integer getProductInOrderId(){
		return productInOrderId;
	}

	
	public void setOrder(Order order){
		this.order = order;
	}


	public Order getOrder(){
		return order;
	}
	
	public void setCommodity(Commodity commodity){
		this.commodity = commodity;
	}


	public Commodity getCommodity(){
		return commodity;
	}
	
	public void setQuantity(Integer Quantity){
		this.quantity = quantity;
	}


	public Integer getQuantity(){
		return quantity;
	}
}