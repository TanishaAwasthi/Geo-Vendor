package geovendor.beans;

import java.sql.Date;

public class Contact {
	
	private int id;
	private String userName,userEmail,userPhno,userQuery;
	private Date date;
	

	public Contact() {
		super();
		
	}
	
	
	public Contact(String userName, String userEmail, String userPhno, String userQuery,Date date) {
		super();
		this.userName = userName;
		this.userEmail = userEmail;
		this.userPhno = userPhno;
		this.userQuery = userQuery;
		this.date = date;
	}
	public Date getDate() {
		return date;
	}


	public void setDate(Date date) {
		this.date = date;
	}

	public int getId() {
		return id;
	}
	public void setId(int id) {
		this.id = id;
	}
	public String getUserName() {
		return userName;
	}
	public void setUserName(String userName) {
		this.userName = userName;
	}
	public String getUserEmail() {
		return userEmail;
	}
	public void setUserEmail(String userEmail) {
		this.userEmail = userEmail;
	}
	public String getUserPhno() {
		return userPhno;
	}
	public void setUserPhno(String userPhno) {
		this.userPhno = userPhno;
	}
	public String getUserQuery() {
		return userQuery;
	}
	public void setUserQuery(String userQuery) {
		this.userQuery = userQuery;
	}
	
	
	
	
	
	

}
