package geovendor.general.servlets;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import geovendor.beans.Business;

import geovendor.dao.VenderDao;

/**
 * Servlet implementation class Add_Location
 */
@WebServlet("/Add_Location")
public class Add_Location extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public Add_Location() {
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
		String lat=request.getParameter("lat");
		String lon=request.getParameter("long");
		System.out.println("lat " + lat);
		System.out.println("long " + lon);
		
		
		Business b=new Business();
		
		b.setLocation_lat(lat);
		b.setLocation_long(lon);
		HttpSession hs=request.getSession(false);

		String email =(String)hs.getAttribute("sessionEmail");
			System.out.println("email" + email);
		
		VenderDao dao=new VenderDao();
		
		int status=		dao.updatelocation(b, email);
		
		if(status>0)
		{
			
			response.sendRedirect("/GeoVendor/jsp/vendor_home.jsp");

			
		}
		
		}
	}


