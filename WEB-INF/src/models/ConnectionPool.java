package models;
import javax.naming.*;
import javax.sql.DataSource;
import java.sql.Connection;
import java.sql.SQLException;

public class ConnectionPool{
	
	public static Connection getConnection(){		
		Connection con = null;
		try{
			InitialContext inx = new InitialContext();

			Context envCtx = (Context) inx.lookup("java:comp/env");

			DataSource dtsrc = (DataSource) envCtx.lookup("jdbc/app");

			con = dtsrc.getConnection();

		}catch(SQLException es){
			es.printStackTrace();
		}catch(NamingException ne){
			ne.printStackTrace();
		}
		
		return con;
	}	
}