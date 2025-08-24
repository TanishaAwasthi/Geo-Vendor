package geovendor.dao;
import geovendor.beans.Business;
import geovendor.beans.Vendor;
import geovendor.dbutils.DbConnection;
import java.sql.*;
public class VenderDao {
	//user registration
private Connection con;
	public int registration(Vendor v) {
		int status=0;
		con=DbConnection.openConnection();
		String strInsert="insert into vendor(email, password, name, phone, address, profile_pic, date)values(?,?,?,?,?,?,?)";
		PreparedStatement ps=null;
		try {
			ps=con.prepareStatement(strInsert);
			ps.setString(1,v.getEmail());
			ps.setString(2,v.getPassword());
			ps.setString(3,v.getName());
			ps.setString(4,v.getPhone());
			ps.setString(5,v.getAddress());
			ps.setString(6,v.getProfile_pic());
			ps.setDate(7,v.getDate());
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
	
	//vendor login
	public boolean checkLogin(String email, String password) {
		
		con=DbConnection.openConnection();
		PreparedStatement ps=null;
		ResultSet rs=null;
		
		String selectQuery="select * from vendor where email=? and password=?";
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

	
	//view Profile method
	
	public Vendor vendorProfile(String emailId)
	{
		con=DbConnection.openConnection();
		String selectQuery="select * from vendor where email=?";
		PreparedStatement ps=null;
		ResultSet rs=null;
		Vendor v=null;
		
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
			String uPic=rs.getString("profile_pic");
			String uPass=rs.getString("password");
			
			//bean class object to store value that is being fetch from user table
			v=new Vendor();
			v.setEmail(emailId);
			v.setName(uName);
			v.setPhone(uPhone);
			v.setAddress(uAddress);
			v.setProfile_pic(uPic);
			v.setPassword(uPass);
		}
		catch(SQLException se) {
			se.printStackTrace();
			
		}
		
		return v;//returning vendor  class object
	
}
	
	//editprofile method start here

	public int editProfile(Vendor v, String email) {
		
		int status=0;
		
		con=DbConnection.openConnection();
		PreparedStatement ps=null;
		try { //email, password, name, phone, address, profile_pic, date
			String updateQuery="update vendor set phone=?,name=?,address=?,profile_pic=? where email=?";
			ps=con.prepareStatement(updateQuery);
			ps.setString(1, v.getPhone());
			ps.setString(2, v.getName());
			ps.setString(3, v.getAddress());
			ps.setString(4, v.getProfile_pic());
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
	
	public int addBusiness(String email, Business bs) {
		int status=0;
		con=DbConnection.openConnection();
		PreparedStatement ps= null;
		//email, business_category, business_name, description, location_lat, location_long, phone, address, gst_no
		String addQurey ="insert into business(email,business_category, business_name, description,phone, address, gst_no,business_icon)values(?,?,?,?,?,?,?,?)";
		try {
			ps=con.prepareStatement(addQurey);
			ps.setString(1, email);
			ps.setString(2, bs.getBcategory());
			ps.setString(3, bs.getBname());
			ps.setString(4, bs.getBdescription());
			ps.setString(5, bs.getBphone());
			ps.setString(6, bs.getBaddress());
			ps.setString(7, bs.getBgst());
			ps.setString(8, bs.getBusiness_icon());
			 System.out.println(ps);
			 
			status=ps.executeUpdate();
			
		}
		catch(SQLException se) {
			se.printStackTrace();
		}
		return status;
	}
	public Business businessProfile(String emailId) {
		con=DbConnection.openConnection();
		String selectQuery="select * from business where email=?";
		PreparedStatement ps=null;
		ResultSet rs=null;
		Business bs=null;
		
		try {
			ps=con.prepareStatement(selectQuery);
			ps.setString(1,emailId);
			System.out.println(ps);
			rs=ps.executeQuery();
			rs.next();//place the cursor at that row
			//email, business_category, business_name, description, location_lat, location_long, phone, address, gst_no, business_icon
			String bName=rs.getString("business_name");
			String bPhone=rs.getString("phone");
			String bAddress=rs.getString("address");
			String bIcon=rs.getString("business_icon");
			String bgst=rs.getString("gst_no");
			
			bs=new Business();
			
			bs.setEmail(emailId);
			bs.setBname(bName);
			bs.setBphone(bPhone);
			bs.setBaddress(bAddress);
			bs.setBusiness_icon(bIcon);
			bs.setBgst(bgst);
			
			
		}
		catch(SQLException se) {
			se.printStackTrace();
			
		}
		return bs;
	}

	public int editBusiness(Business bs, String email) {
		int status=0;
		con=DbConnection.openConnection();
		 PreparedStatement ps=null;
		 try {
			 //email, business_category, business_name, description, location_lat, location_long, phone, address, gst_no, business_icon
			 String updateQuery="update business set business_name=?,address=?,gst_no=?,phone=? where email=? ";
			 ps=con.prepareStatement(updateQuery);
			 ps.setString(1,bs.getBname());
			 ps.setString(2,bs.getBaddress());
			 ps.setString(3,bs.getBgst());
			 ps.setString(4,bs.getBphone());
			 ps.setString(5,email);
			 System.out.println(ps);
			 
			 status=ps.executeUpdate();
			 
		 }
		 catch(SQLException se) {
			 se.printStackTrace();
		 }
		
		return status;
	}

	public boolean checkVendorEmail(String em) {
		con=DbConnection.openConnection();
		PreparedStatement ps=null;
		ResultSet rs=null;
		String sql="select email from vendor where email=?";
		try {
		ps=con.prepareStatement(sql);
		ps.setString(1, em);
		rs=ps.executeQuery();
		if(rs.next())
			return true;
			
			
			
		}catch(SQLException se) {se.printStackTrace();}
		
		
		return false;
	}
	public int updatelocation(Business b,String email ) {
		int status=0;
		con=DbConnection.openConnection();
		PreparedStatement ps= null;
		try {
			String updateQuery="update business set location_lat=?,location_long=? where email=?";
			ps=con.prepareStatement(updateQuery);
			ps.setString(1, b.getLocation_lat());
			ps.setString(2, b.getLocation_long());
			ps.setString(3, email);
			System.out.println(ps);
			status=ps.executeUpdate();//status=1
			
			
			
		}catch(SQLException se) {se.printStackTrace();}
		return status;
	}
}
