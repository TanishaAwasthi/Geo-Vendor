package geovendor.general.servlets;

import java.io.IOException;
import java.io.PrintWriter;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import geovendor.beans.Contact;
import geovendor.dao.GuestDao;
import geovendor.dao.VenderDao;

/**
 * Servlet implementation class Contact_us
 */
@WebServlet("/Contact_us")
public class Contact_us extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public Contact_us() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException{ 
	String em=request.getParameter("uEmail");
	System.out.println("Received Email is "+em);
	VenderDao dao=new VenderDao();
	boolean status=dao.checkVendorEmail(em);
	response.setContentType("text/html");
	PrintWriter out=response.getWriter();
	
	if(status) {
		out.print("true");
		
		
	}
	
}


	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException 
	{
		String userName=request.getParameter("name");
		String userEmail=request.getParameter("email");
		String userPhno=request.getParameter("number");
		String userQuery=request.getParameter("query");
		//data conversion code
		java.util.Date d=new java.util.Date();
		System.out.println("javaDate "+d);
		long dt=d.getTime();//1970
		java.sql.Date sqlDate=new java.sql.Date(dt);//conversion of util date into sql date
		
		System.out.println("name is "+userName);
		System.out.println("email is "+userEmail);
		System.out.println("phonenumber is "+userPhno);
		System.out.println("Query is "+userQuery);
		
		GuestDao dao=new GuestDao();
		Contact c=new Contact(userName,userEmail,userPhno,userQuery,sqlDate);//create bean class object
		System.out.println("SQL Date is "+sqlDate);
		int status= dao.addContact(c);
		if(status>0)
		{request.setAttribute("message","Thankyou for your support");
		RequestDispatcher rd=request.getRequestDispatcher("/jsp/contact_us.jsp");
		rd.forward(request, response);
		}
		
		
		
		//passesrequest to dao class(chef)
		////servlet is just like waiter-> it workson service layer
		//small amount of data like id and pass-> no object required
		// but huge amount of data -> like regis. details-> object req.
		//bean class
		
	}

}