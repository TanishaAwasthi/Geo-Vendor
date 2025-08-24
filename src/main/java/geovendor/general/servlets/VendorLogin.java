package geovendor.general.servlets;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import geovendor.dao.VenderDao;
import geovendor.utilities.CustomMessage;

/**
 * Servlet implementation class VendorLogin
 */
@WebServlet("/VendorLogin")
public class VendorLogin extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public VendorLogin() {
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
		String email=request.getParameter("email");
		String password=request.getParameter("password");
		System.out.println(email+password);
		
		VenderDao dao=new VenderDao();
		
		
		boolean status= dao.checkLogin(email,password);
		
		if(status==true)
		{
			HttpSession hs=request.getSession();//it will create a session
			System.out.println("seesionId"+hs.getId());//it will return unique session ID
			hs.setAttribute("sessionEmail", email);//binding value in session scope
			hs.setAttribute("role", "vendor");
			
			response.sendRedirect("/GeoVendor/jsp/vendor_home.jsp");
		}
		else
		{
			request.setAttribute("message",CustomMessage.Login_Error);
		RequestDispatcher rd=request.getRequestDispatcher("/jsp/vendorlogin.jsp");
		rd.forward(request, response);
		}
	}
	

}
