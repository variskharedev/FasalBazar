package models;

import java.util.*;
import java.io.*;
import java.sql.*;
import models.*;

public class Order{
	private Integer orderId;
	private User user;
	

	//############# constructors ###################//

	// ############### methods ######################//

	
public static int placeOrder(Integer userId){
		int genKey = 0;
		Connection con = ConnectionPool.getConnection();

		try{
			
			String query = "insert into orders (user_id) value (?)";
			PreparedStatement pst = con.prepareStatement(query,PreparedStatement.RETURN_GENERATED_KEYS);
			pst.setInt(1,userId);
			
			
			
			int x = pst.executeUpdate();
			if(x==1){
				ResultSet generatedKeys = pst.getGeneratedKeys();
				if(generatedKeys.next()){
					genKey = generatedKeys.getInt(1);
				}
			}
		con.close();
		}catch(SQLException e){
			e.printStackTrace();
		}
		return genKey;
	
	} 

	public void deleteOrders(Integer userId){
			
			Connection con = ConnectionPool.getConnection();

try{
			
			String query = "delete from orders where user_id=?";
			PreparedStatement ps = con.prepareStatement(query);
			ps.setInt(1,userId);
			int x = ps.executeUpdate();
			if(x>1){
				System.out.println("inside orders");			 
			}
			con.close();
		}catch(SQLException e){
			e.printStackTrace();
		}
		
}



	//#################### getter setter ##################//
	public void setOrderId(Integer orderId){
		this.orderId = orderId;
	}


	public Integer getOrderId(){
		return orderId;
	}

	
	public void setUser(User user){
		this.user = user;
	}


	public User getUser(){
		return user;
	}
}