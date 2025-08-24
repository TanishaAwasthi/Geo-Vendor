package geovendor.user.servlets;

import java.io.File;
import java.io.IOException;
import java.io.PrintWriter;

import javax.servlet.ServletContext;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;

import geovendor.beans.User;

import geovendor.dao.UserDao;



/**
 * Servlet implementation class User_Registration
 */
@WebServlet("/User_Registration")
@MultipartConfig
public class User_Registration extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public User_Registration() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String em=request.getParameter("uEmail");
		System.out.println("Received Email is "+em);
		UserDao dao=new UserDao();
		boolean status=dao.checkUserEmail(em);
		response.setContentType("text/html");
		PrintWriter out=response.getWriter();
		
		if(status) {
			out.print("true");
			
			
		}
		
	}
	

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String userEmail=request.getParameter("email");
		String userPass=request.getParameter("password");
		String userPhno=request.getParameter("number");
		String userName=request.getParameter("name");
		String userAddress=request.getParameter("address");
		System.out.println(userEmail+userPass+userName+userPhno+userAddress);
		//fetching upload file data
		Part p=request.getPart("userimage");
		String fileName=p.getSubmittedFileName();
		long size=p.getSize();//bytes
		System.out.println("File Name and size is "+fileName+""+size);
		ServletContext sc=getServletContext();//GenericServlet
		//reference of exiting context
		String serverPath=sc.getRealPath("");//return the path
		System.out.println("Path is "+serverPath);//return the path of the hosted website
		String folderName="userImages";
		String fullPath=serverPath+folderName;
		
		
		File f=new File(fullPath);//creating object
		String picPath="";
		String dbPath=""; //store the image path for database table
	if(!f.exists())//this is a method of file class
	{
		f.mkdir();
		System.out.println("Directory/folder created");
	}

		picPath=fullPath+File.separator+fileName;
		
		dbPath=folderName+File.separator+fileName;
		
		p.write(picPath);//upload image on the given path 
		
		//creating bean call object
		//data conversion code
		
		  java.util.Date d=new java.util.Date(); 
		  System.out.println("javaDate "+d);
		  long dt=d.getTime();//1970 java.sql.Date sqlDate=new
		  java.sql.Date sqlDate=new java.sql.Date(dt);//conversion of util date into sql date
		 
		  
		//creating bean call object
		  User u=new User(userEmail, userPass, userName, userPhno, userAddress,dbPath, sqlDate);
		  UserDao dao=new UserDao();
		  int status=dao.userregistration(u);
		  System.out.println(status);
		  if(status>0)
		  {
			  response.sendRedirect("/GeoVendor/user/userlogin.jsp");
		  }
		
		
		
		//passesrequest to dao class(chef)
		////servlet is just like waiter-> it workson service layer
		//small amount of data like id and pass-> no object required
		// but huge amount of data -> like regis. details-> object req.
		//bean class
		
	}

}

