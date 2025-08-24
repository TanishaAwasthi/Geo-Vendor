package geovendor.user.servlets;

import java.io.File;
import java.io.IOException;

import javax.servlet.ServletContext;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;

import geovendor.beans.User;

import geovendor.dao.UserDao;


/**
 * Servlet implementation class UserEditProfile
 */
@WebServlet("/UserEditProfile")
public class UserEditProfile extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public UserEditProfile() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
Part p=request.getPart("userimage");
		
		//
		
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
		
		p.write(picPath);
		
		String uName=request.getParameter("name");
		String uPhone=request.getParameter("phone");
		String uAddress=request.getParameter("address");
		//to get the identify logged-IN vendor(role)
		
		HttpSession hs=request.getSession(false);
		String email=(String)hs.getAttribute("sessionEmail");
		
		User u=new User();//creating bean class object
		u.setName(uName);
		u.setPhone(uPhone);
		u.setAddress(uAddress);
		u.setEmail(email); //  use for basis of modified data
		u.setUserImage(dbPath);
		UserDao dao=new UserDao();
		int status=dao.usereditProfile(u,email);
		if(status>0)
		{
			response.sendRedirect("/GeoVendor/user/user_home.jsp");
			
			
		}
		
	}

	}


