package geovendor.dao;

import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

import geovendor.beans.Contact;
import geovendor.beans.Feedback;
import geovendor.beans.VendorFeedback;
import geovendor.dbutils.DbConnection;

public class AdminDao {
	
	//all contact code start here
private Connection con;
	
	private ArrayList<Contact> contactList;
	public 	ArrayList<Contact>	viewAllContacts()
	
	
	{
		
		contactList=new ArrayList<Contact>();
		
		Contact c=null;
	
		
		String sql="select * from contact";
		con=DbConnection.openConnection();
		PreparedStatement ps=null;
		ResultSet rs=null;
		
		try {
			ps=con.prepareStatement(sql);
			rs=ps.executeQuery();
				while(rs.next())
			{
//id, userName, userEmail, userPhno, userQuery, date
				String name=rs.getString("userName"); //fill the field under the string same as it is contact table 
				
				String email=rs.getString("userEmail");
				String question=rs.getString("userQuery");
				String phone=rs.getString("userPhno");
				Date d=rs.getDate("date");
				c=new Contact(name, email, phone, question, d);
				c.setId(rs.getInt("id"));
				contactList.add(c);
				
				//String name=rs.getString("name");
			}
			
		}
		catch(SQLException se)
		{
			se.printStackTrace();
		}
		return contactList;
		
	}
	
	//all feedback
	private ArrayList<Feedback> feedbackList;
	public 	ArrayList<Feedback>	viewAllFeedback()
	{
		
		feedbackList=new ArrayList<Feedback>();
		
		Feedback f=null;
	
		
		String sql="select * from feedback";
		con=DbConnection.openConnection();
		PreparedStatement ps=null;
		ResultSet rs=null;
		
		try {
			ps=con.prepareStatement(sql);
			rs=ps.executeQuery();
				while(rs.next())
			{
//id, name, email, rating, remark, date
				String name=rs.getString("name"); //fill the field under the string same as it is contact table 
				
				String email=rs.getString("email");
				String rating=rs.getString("rating");
				String remark=rs.getString("remark");
				Date d=rs.getDate("date");
				f=new Feedback(name, email, rating, remark, d);
				f.setId(rs.getInt("id"));
				feedbackList.add(f);
				
				//String name=rs.getString("name");
			}
			
		}
		catch(SQLException se)
		{
			se.printStackTrace();
		}
		return feedbackList;
	}
	
	private ArrayList<VendorFeedback> vendorfeedbackList;
	public 	ArrayList<VendorFeedback>	viewAllVendorFeedback()
	{
		
		vendorfeedbackList=new ArrayList<VendorFeedback>();
		
		VendorFeedback vf=null;
	
		
		String sql="select * from feedback2";
		con=DbConnection.openConnection();
		PreparedStatement ps=null;
		ResultSet rs=null;
		
		try {
			ps=con.prepareStatement(sql);
			rs=ps.executeQuery();
				while(rs.next())
			{
//id, name, email, rating, remark, date
				String name=rs.getString("name"); //fill the field under the string same as it is contact table 
				
				String email=rs.getString("email");
				String rating=rs.getString("rating");
				String remark=rs.getString("remark");
				Date d=rs.getDate("date");
				vf=new VendorFeedback(name, email, rating, remark, d);
				vf.setId(rs.getInt("id"));
				vendorfeedbackList.add(vf);
				
				//String name=rs.getString("name");
			}
			
		}
		catch(SQLException se)
		{
			se.printStackTrace();
		}
		return vendorfeedbackList;
	}
	
	
	
	
	

	public boolean login(String email, String pass) {
		if(email.equals("abc@gmail.com") && pass.equals("admin"))
			return true;
		return false;
	}
	
	public int deleteContact(String[]idArray) {
		 int status=0;
		 con=DbConnection.openConnection();
		 PreparedStatement ps=null;
		 String delQuery="delete from contact where id=?";
		 try {
			 con.setAutoCommit(false);
			 ps=con.prepareStatement(delQuery);
			 for(int i=0;i<idArray.length;i++) {
				 ps.setInt(1, Integer.parseInt(idArray[i]));
				 ps.addBatch();
			 }
			 int flag=0;
			 int[] deleStatus=ps.executeBatch();
			 for(int i=0;i<deleStatus.length;i++) {
				 if(deleStatus[i]<0) {
					 flag=1;
					 break;
				 }
			 }
			 if(flag==0) {
				 status=1;
				 con.setAutoCommit(true);
				 return status;
				 
			 }
			 
		 }
		 catch(SQLException se)
			{
				se.printStackTrace();
			}
			return status;
		}

	
	public int deleteFeedback(String[]idArray) {
		 int status=0;
		 con=DbConnection.openConnection();
		 PreparedStatement ps=null;
		 String delQuery="delete from feedback where id=?";
		 try {
			 con.setAutoCommit(false);
			 ps=con.prepareStatement(delQuery);
			 for(int i=0;i<idArray.length;i++) {
				 ps.setInt(1, Integer.parseInt(idArray[i]));
				 ps.addBatch();
			 }
			 int flag=0;
			 int[] deleStatus=ps.executeBatch();
			 for(int i=0;i<deleStatus.length;i++) {
				 if(deleStatus[i]<0) {
					 flag=1;
					 break;
				 }
			 }
			 if(flag==0) {
				 status=1;
				 con.setAutoCommit(true);
				 return status;
				 
			 }
			 
		 }
		 catch(SQLException se)
			{
				se.printStackTrace();
			}
			return status;
		}
	
	public int deleteVendorFeedback(String[]idArray) {
		 int status=0;
		 con=DbConnection.openConnection();
		 PreparedStatement ps=null;
		 String delQuery="delete from feedback2 where id=?";
		 try {
			 con.setAutoCommit(false);
			 ps=con.prepareStatement(delQuery);
			 for(int i=0;i<idArray.length;i++) {
				 ps.setInt(1, Integer.parseInt(idArray[i]));
				 ps.addBatch();
			 }
			 int flag=0;
			 int[] deleStatus=ps.executeBatch();
			 for(int i=0;i<deleStatus.length;i++) {
				 if(deleStatus[i]<0) {
					 flag=1;
					 break;
				 }
			 }
			 if(flag==0) {
				 status=1;
				 con.setAutoCommit(true);
				 return status;
				 
			 }
			 
		 }
		 catch(SQLException se)
			{
				se.printStackTrace();
			}
			return status;
		}
	}

