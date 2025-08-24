package geovendor.dao;

import geovendor.beans.Contact;
import geovendor.beans.Feedback;
import geovendor.beans.User;
import geovendor.dbutils.DbConnection;

import java.sql.*;
import java.util.ArrayList;
public class GuestDao {
	private Connection con;//it will hold the reference of connected database
    
	public ArrayList<User>allFeedback(){
		con=DbConnection.openConnection();
		//email, password, name, phone, address, userImage, date 
		//id, name, email, rating, remark, date
		String sql="select f.name,f.rating,f.remark, u.userImage from feedback f, user u where u.email=f.email order by f.date desc limit 6 ";
		
		User u=null;
		Feedback feed=null;
		
		PreparedStatement ps=null;
		ResultSet rs=null;
		ArrayList<User>userList=new ArrayList<>();
		
		
		try {
			ps=con.prepareStatement(sql);
			rs=ps.executeQuery();
			while(rs.next()) 
			{
				
				String uName=rs.getString("name");
				String uRating=rs.getString("rating");
				String uRemark=rs.getString("remark");
				String uPic=rs.getString("userImage");
				
				//creating feddback Bean Class object
				feed=new Feedback();
				feed.setName(uName);
				feed.setRating(uRating);
				feed.setRemark(uRemark);
				
				u=new User();
				u.setUserImage(uPic);
				u.setFb(feed);
				
				userList.add(u);
				
			}
			
			
			
			
		}
		
		catch(SQLException se) {se.printStackTrace();}
		
		return userList;
	}
	
	public int addContact(Contact c) {
		
		String name=c.getUserName();
		String email=c.getUserEmail();
		String phone=c.getUserPhno();
		String query=c.getUserQuery();
		con=DbConnection.openConnection();//connection establish=> geo_db
		
		int status=0;
		PreparedStatement ps=null;
		
		try {
			String strInsert="insert into contact(userName, userEmail, userPhno, userQuery, date)values(?,?,?,?,?)";//? is means is placeholder
			//it is interface
			
			ps=con.prepareStatement(strInsert);//it is passes the query then dbms>compiler>compile>store it into buffer and assign the address of the buffer to the ps
			ps.setString(1,c.getUserName());
			ps.setString(2,c.getUserEmail());
			ps.setString(3,c.getUserPhno());
			ps.setString(4,c.getUserQuery());
			ps.setDate(5,c.getDate());
			System.out.println(ps);
			status=ps.executeUpdate();//insert 
			System.out.println("query status is "+status);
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

}
