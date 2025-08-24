package geovendor.beans;

import java.sql.Date;

public class User {
 private String email, password, name, phone, address, userImage;
 private Date date;
 private Feedback fb;
public User() {
	super();
	// TODO Auto-generated constructor stub
}
public User(String email, String password, String name, String phone, String address, String userImage, Date date) {
	super();
	this.email = email;
	this.password = password;
	this.name = name;
	this.phone = phone;
	this.address = address;
	this.userImage = userImage;
	this.date = date;
}
public String getEmail() {
	return email;
}
public void setEmail(String email) {
	this.email = email;
}
public String getPassword() {
	return password;
}
public void setPassword(String password) {
	this.password = password;
}
public String getName() {
	return name;
}
public void setName(String name) {
	this.name = name;
}
public String getPhone() {
	return phone;
}
public void setPhone(String phone) {
	this.phone = phone;
}
public String getAddress() {
	return address;
}
public void setAddress(String address) {
	this.address = address;
}
public String getUserImage() {
	return userImage;
}
public void setUserImage(String userImage) {
	this.userImage = userImage;
}
public Date getDate() {
	return date;
}
public void setDate(Date date) {
	this.date = date;
}
public Feedback getFb() {
	return fb;
}
public void setFb(Feedback fb) {
	this.fb = fb;
}

 
 
}
