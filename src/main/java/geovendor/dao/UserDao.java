package geovendor.dao;






import geovendor.beans.Business;
import geovendor.beans.User;

import geovendor.dbutils.DbConnection;
import java.sql.*;
import java.util.ArrayList;


public class UserDao {
	//user registration
private Connection con;
	public int userregistration(User u) {
		int status=0;
		con=DbConnection.openConnection();
		String strInsert="insert into user(email, password, name, phone, address, userImage, date)values(?,?,?,?,?,?,?)";
		PreparedStatement ps=null;
		try {
			
			ps=con.prepareStatement(strInsert);
			ps.setString(1,u.getEmail());
			ps.setString(2,u.getPassword());
			ps.setString(3,u.getName());
			ps.setString(4,u.getPhone());
			ps.setString(5,u.getAddress());
			ps.setString(6,u.getUserImage());
			ps.setDate(7,u.getDate());
			System.out.println(ps);
			
		status=	ps.executeUpdate();
			
		}
		catch(SQLException se) {
			
			se.printStackTrace();
		}
finally {
			
			try {
				
				if(ps!=null)
					ps.close();//inner room 
				if(con!=null)
					con.close();//outer room
				
				
				
			}
			catch(SQLException se) 
			{
				
				se.printStackTrace();
				
				
				
			}
		}
		
		return status;
		
		
		
	}
	
	//User login
		public boolean checkLogin(String email, String password) {
			
			con=DbConnection.openConnection();
			PreparedStatement ps=null;
			ResultSet rs=null;
			
			String selectQuery="select * from user where email=? and password=?";
			try {
				ps=con.prepareStatement(selectQuery);
				ps.setString(1, email);
				ps.setString(2, password);
				System.out.println(ps);
				rs=ps.executeQuery();//only for select query
				if (rs.next()==true)//if show that email and password exists
				{
					return true;
				}
				
			}
			catch(SQLException se)
			{
				se.printStackTrace();
			}
	finally {
				
				try {
					
					if(ps!=null)
						ps.close();//inner room 
					if(con!=null)
						con.close();//outer room
					
					
					
				}
				catch(SQLException se) 
				{
					
					se.printStackTrace();
					
					
					
				}
			}
			
			return false;
			
			
		}

		public boolean checkUserEmail(String em) {
			con=DbConnection.openConnection();
			PreparedStatement ps=null;
			ResultSet rs=null;
			String sql="select email from user where email=?";
			try {
			ps=con.prepareStatement(sql);
			ps.setString(1, em);
			rs=ps.executeQuery();
			if(rs.next())
				return true;
				
				
				
			}catch(SQLException se) {se.printStackTrace();}
			
			
			return false;
		}
		public int usereditProfile(User u, String email) {
			
			int status=0;
			
			con=DbConnection.openConnection();
			PreparedStatement ps=null;
			try { //email, password, name, phone, address, profile_pic, date
				String updateQuery="update user set phone=?,name=?,address=?,userImage=? where email=?";
				ps=con.prepareStatement(updateQuery);
				ps.setString(1, u.getPhone());
				ps.setString(2, u.getName());
				ps.setString(3, u.getAddress());
				ps.setString(4, u.getUserImage());
				ps.setString(5, email);
				System.out.println(ps);
				status=ps.executeUpdate();//status=1
				
			}
			catch(SQLException se) 
			{
				
				se.printStackTrace();
			}
			
			
			
			return status;
		}
		public User userProfile(String emailId)
		{
			con=DbConnection.openConnection();
			String selectQuery="select * from user where email=?";
			PreparedStatement ps=null;
			ResultSet rs=null;
			User u=null;
	
			try {
				
				ps=con.prepareStatement(selectQuery);
				ps.setString(1, emailId);
				System.out.println(ps);
				rs=ps.executeQuery();
				rs.next();//place the cursor at that row
				//email, password, name, phone, address, profile_pic, date
				String uName=rs.getString("name");
				String uPhone=rs.getString("phone");
				String uAddress=rs.getString("address");
				String uPic=rs.getString("userImage");
				String uPass=rs.getString("password");
				
				//bean class object to store value that is being fetch from user table
				u=new User();
				u.setEmail(emailId);
				u.setName(uName);
				u.setPhone(uPhone);
				u.setAddress(uAddress);
				u.setUserImage(uPic);
				u.setPassword(uPass);
			}
			catch(SQLException se) {
				se.printStackTrace();
				
			}
			
			return u;//returning vendor  class object
		
	}
        private ArrayList<Business>businessList;
		public ArrayList<Business> viewAllBusiness() 
		{
			businessList=new ArrayList<Business>();
			Business b=null;
			String sql="select * from business where location_lat <>'' and location_long<>'' ";
			 con=DbConnection.openConnection();
			 PreparedStatement ps=null;
				ResultSet rs=null;
				
				try {
					ps=con.prepareStatement(sql);
					rs=ps.executeQuery();
						while(rs.next())
					{
			 
					//email, business_category, business_name, description, location_lat, location_long, phone, address, gst_no, business_icon
					String email=rs.getString("email");
					String category=rs.getString("business_category");
					String name=rs.getString("business_name");
					String dis=rs.getString("description");
					String loclat=rs.getString("location_lat");
					String loclon=rs.getString("location_long");
					String phone=rs.getString("phone");
					String address=rs.getString("address");
					String gst=rs.getString("gst_no");
					String icon=rs.getString("business_icon");
					//b=new Business(email,category,name,dis,loclat,loclon,phone,address,gst,icon);
					b=new Business();
					b.setBaddress(address);
					b.setBname(name);
					b.setLocation_lat(loclat);
					b.setLocation_long(loclon);
					b.setBphone(phone);
					
					b.setBdescription(dis);
					b.setBusiness_icon(icon);
					businessList.add(b);
					}
				}
				catch(SQLException se)
				{
					se.printStackTrace();
				}	
				
			return businessList;
		}
}
		

	
	
	
	
	
	
	
	/*
	 * private Connection con;
	 * 
	 * public int addUserfeedback(Feedback f) { String name=f.getName(); String
	 * email=f.getEmail(); String star=f.getRating(); String remark=f.getRemark();
	 * con = DbConnection.openConnection();//connection establish=> geo_db
	 * 
	 * int status=0; PreparedStatement ps=null;
	 * 
	 * try { String
	 * strInsert="insert into feedback(name, email, rating, remark, date)values(?,?,?,?,?)"
	 * ;//? is means is placeholder //it is interface
	 * 
	 * ps=con.prepareStatement(strInsert);//it is passes the query then
	 * dbms>compiler>compile>store it into buffer and assign the address of the
	 * buffer to the ps ps.setString(1,f.getName()); ps.setString(2,f.getEmail());
	 * ps.setString(3,f.getRating()); ps.setString(4,f.getRemark());
	 * ps.setDate(5,f.getDate()); System.out.println(ps);
	 * status=ps.executeUpdate();//insert
	 * System.out.println("query status is "+status); } catch(SQLException se) {
	 * 
	 * se.printStackTrace();
	 * 
	 * } finally {
	 * 
	 * try {
	 * 
	 * if(ps!=null) ps.close();//inner room if(con!=null) con.close();//outer room
	 * 
	 * 
	 * 
	 * } catch(SQLException se) {
	 * 
	 * se.printStackTrace();
	 * 
	 * 
	 * 
	 * } }
	 * 
	 * return status;
	 * 
	 * 
	 * 
	 * }
	 */

