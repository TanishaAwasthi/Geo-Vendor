package geovendor.beans;

import java.sql.Date;

public class Vendor {
 private String email, password, name, phone, address, profile_pic;
 private Date date;
public Vendor() {
	super();
	// TODO Auto-generated constructor stub
}
public Vendor(String email, String password, String name, String phone, String address, String profile_pic, Date date) {
	super();
	this.email = email;
	this.password = password;
	this.name = name;
	this.phone = phone;
	this.address = address;
	this.profile_pic = profile_pic;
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
public String getProfile_pic() {
	return profile_pic;
}
public void setProfile_pic(String profile_pic) {
	this.profile_pic = profile_pic;
}
public Date getDate() {
	return date;
}
public void setDate(Date date) {
	this.date = date;
}
 
 
}
