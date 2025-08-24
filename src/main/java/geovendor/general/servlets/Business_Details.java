package geovendor.general.servlets;

import java.io.IOException;
import java.util.TreeMap;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import geovendor.beans.Business;
import geovendor.dao.VenderDao;

/**
 * Servlet implementation class Business_Details
 */
@WebServlet("/Business_Details")
public class Business_Details extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public Business_Details() {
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
TreeMap<String,String>iconMap=new TreeMap<>();
		
		iconMap.put("shop", "fas fa-store");
		iconMap.put("school", "fas fa-school");
		iconMap.put("hospital", "fas fa-hospital");
		iconMap.put("hotel", "fas fa-hotel");
		iconMap.put("resturant", "fas fa-utensils");
		iconMap.put("private_office", "fas fa-building");
		iconMap.put("other", "fas fa-map-marker-alt");
		
		
		
		String bname=request.getParameter("name");
		String bcategory=request.getParameter("category");
		String bdescription=request.getParameter("description");
		String bphone=request.getParameter("phone");
		String baddress=request.getParameter("address");
		String bgst=request.getParameter("gst");
		
		
		
		HttpSession hs=request.getSession(false);
		String email =(String)hs.getAttribute("sessionEmail");
		System.out.println(bname+bcategory+bdescription+bphone+baddress+bgst+email);
		
		Business bs = new Business(email, bcategory, bname, bdescription, bcategory, bdescription, bphone, baddress, bgst, email);
	
		System.out.println(iconMap.get(bcategory));
		bs.setBusiness_icon(iconMap.get(bcategory));
		
		
		VenderDao dao=new VenderDao();
		
		int status=dao.addBusiness(email,bs);
		if(status>0) {
			response.sendRedirect("/GeoVendor/jsp/add_location.jsp");
		}
		
	}

	}


