package geovendor.general.servlets;

import java.io.File;
import java.io.IOException;

import javax.servlet.ServletContext;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;

import geovendor.beans.Vendor;
import geovendor.dao.VenderDao;

/**
 * Servlet implementation class VendorEditProfile
 */
@WebServlet("/VendorEditProfile")
@MultipartConfig
public class VendorEditProfile extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public VendorEditProfile() {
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
		Part p=request.getPart("profilePic");
		
		//
		
		String fileName=p.getSubmittedFileName();
		long size=p.getSize();//bytes
		System.out.println("File Name and size is "+fileName+""+size);
		ServletContext sc=getServletContext();//GenericServlet
		//reference of exiting context
		String serverPath=sc.getRealPath("");//return the path
		System.out.println("Path is "+serverPath);//return the path of the hosted website
		String folderName="profileImages";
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
		
		String vName=request.getParameter("name");
		String vPhone=request.getParameter("phone");
		String vAddress=request.getParameter("address");
		//to get the identify logged-IN vendor(role)
		
		HttpSession hs=request.getSession(false);
		String email=(String)hs.getAttribute("sessionEmail");
		
		Vendor v=new Vendor();//creating bean class object
		v.setName(vName);
		v.setPhone(vPhone);
		v.setAddress(vAddress);
		v.setEmail(email); //  use for basis of modified data
		v.setProfile_pic(dbPath);
		VenderDao dao=new VenderDao();
		int status=dao.editProfile(v,email);
		if(status>0)
		{
			response.sendRedirect("/GeoVendor/jsp/vendor_home.jsp");
			
			
		}
		
	}

}
