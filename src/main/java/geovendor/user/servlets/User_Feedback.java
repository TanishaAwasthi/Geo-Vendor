package geovendor.user.servlets;

import java.io.IOException;
import java.io.PrintWriter;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import geovendor.beans.Feedback;
import geovendor.dao.FeedbackDao;
import geovendor.dao.VenderDao;


/**
 * Servlet implementation class User_Feedback
 */
@WebServlet("/User_Feedback")
public class User_Feedback extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public User_Feedback() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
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


	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		String userName=request.getParameter("name");
		String userEmail=request.getParameter("email");
		String userRating=request.getParameter("rating");
		String userRemark=request.getParameter("remark");
		
		java.util.Date d=new java.util.Date();
		System.out.println("Java date is "+d);
		long dt=d.getTime();
		System.out.println(dt);//prints number of milliseconds since 1st January 1970
		java.sql.Date sqlDate=new java.sql.Date(dt);
		System.out.println("SQL date is "+sqlDate);
		
		 
		System.out.println("name is "+userName);
		System.out.println("email is "+userEmail);
		System.out.println("user rating is "+userRating+" star");
		System.out.println("user remark is "+userRemark);
		
	FeedbackDao dao=new FeedbackDao();
		
		Feedback f=new Feedback(userName, userEmail, userRating, userRemark,sqlDate); 
		
		int status=dao.addFeedback(f);
		if(status>0) 
		{
			request.setAttribute("message","Thanks for your feedback");
			RequestDispatcher rd=request.getRequestDispatcher("/user/userfeedback.jsp");
			rd.forward(request, response);
			
			
		}
	}
		
	}

