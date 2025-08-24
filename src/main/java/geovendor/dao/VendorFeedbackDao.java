package geovendor.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;


import geovendor.beans.VendorFeedback;
import geovendor.dbutils.DbConnection;

public class VendorFeedbackDao {
	private Connection con;
	
	
	
	
	public int addVendorFeedback(VendorFeedback f) 
	{
		con=DbConnection.openConnection();
		int status=0;
		PreparedStatement ps=null;
		
		try
		{
			
			//check for email existence
			String query="";
			if(checkEmail(f.getEmail())==false)
			{
			 String query1="insert into feedback2(Name, Email, rating, remark, date)values(?,?,?,?,?)";
			 ps=con.prepareStatement(query1);
				ps.setString(1, f.getName());
				ps.setString(2, f.getEmail());
				ps.setString(3, f.getRating());
				ps.setString(4, f.getRemark());
				ps.setDate(5, f.getDate());
				System.out.println(ps);
				
				status=ps.executeUpdate();
				System.out.println("query status is "+status);
			 
			}
			 else {
				 con=DbConnection.openConnection();
				 String query2="update feedback2 set rating=?,remark=?,date=? where Email=?";
				 ps=con.prepareStatement(query2);
					ps.setString(1, f.getRating());
					ps.setString(2, f.getRemark());
					ps.setDate(3, f.getDate());
					ps.setString(4, f.getEmail());
				
					System.out.println(ps);
					
					status=ps.executeUpdate();
					System.out.println("query status is "+status);
			 
			 }
			 
			//String strInserts="insert into feedback(Name, Email, rating, remark, date)values(?,?,?,?,?)";
			
		}
		catch(SQLException se)
		{
			se.printStackTrace();
		}
		finally
		{
			try 
			{
				if(ps!=null)
					ps.close();
				if(con!=null)
					con.close();
			}
			catch(SQLException se)
			{
				se.printStackTrace();
			}
		}
		return status;
	}
public boolean checkEmail(String EmailId) {
		
		String strsql="select Email from feedback2 where Email=?";
		con=DbConnection.openConnection();
		PreparedStatement ps=null;
		ResultSet rs=null;
		try {
			
			ps=con.prepareStatement(strsql);
			ps.setString(1, EmailId);
			rs=ps.executeQuery();
			if(rs.next())
				return true;	
		}
		catch(SQLException se) {se.printStackTrace();}
		
		return false;
	}

}
