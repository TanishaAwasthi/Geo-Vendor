<%@page import="org.apache.el.parser.AstDiv"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@page import="geovendor.dao.*,geovendor.beans.*,java.util.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Vendor Feedback Listing</title>

<%@include file="/admin/admin_header.html" %>
<%@include file="/common_html/all_css.html"%>

</head>
<style>
video#bgVideo {
    position: fixed;
    right: 0;
    bottom: 0;
    min-width: 100%; 
    min-height: 100%;
    z-index: -1;
    object-fit: cover;
}



</style>
<body>
<video autoplay muted loop id="bgVideo">
    <source src="/GeoVendor/videos/bg_video.mp4" type="video/mp4">
</video>
<!-- admin header
side bar -->

<div class="main-body">

<div class="container text-center mt-5 ">

<h1 style ="color: #e4ba60">Vendor Feedback Details Are As Follows</h1>

</div>
<%
AdminDao dao=new AdminDao();
ArrayList<VendorFeedback>vendorfeedbackList=dao.viewAllVendorFeedback();
if(vendorfeedbackList.size()>0)
{

	
%>
<form method="post" action="/GeoVendor/VendorDeleteFeedback">
<!-- table start here -->
<table class="table">
  <thead>
     <tr class="t-row">
    <th scope="col">Select</th>
      <th scope="col">SR No</th>
      <th scope="col">Rating</th>
      <th scope="col">Name</th>
      <th scope="col">Remark</th>
      <th scope="col">Date</th>
    </tr>
  </thead>
  <tbody>
<%

for(VendorFeedback vf:vendorfeedbackList)
{
%>
<tr>
<th><input type="checkbox" name="chk" class="form-check-input" value="<%=vf.getId()%>"></th>
<th><%=vf.getId() %></th>

<td>Rating:<%=vf.getRating() %></td>
<td>Given by:<%=vf.getName() %></td>
<td><button type="button" class="btn"  style="background-color: #83afd4;"data-bs-toggle="modal" data-bs-target="#exampleModal<%=vf.getId()%>">
  Click to View
  </button></td>
<td><%=vf.getDate() %></td>
</tr>
<div class="modal fade" id="exampleModal<%=vf.getId()%>" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
  <div class="modal-dialog modal-md">
    <div class="modal-content">
      <div class="modal-header">
        <h1 class="modal-title fs-5" id="exampleModalLabel">Remark</h1>
        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
      </div>
      <div class="modal-body">
        <p>
        <strong>Remark:</strong><%=vf.getRemark()%></p>
      </div>
      <div class="modal-footer">
        <button type="button" class="btn" data-bs-dismiss="modal"  style="background-color: #83afd4;">Close</button>
      
      </div>
    </div>
  </div>
</div>


<%} %>



</tbody>
</table>
<div class="text-center">
<button class="btn" id="btndelete"style="background-color: #83afd4;">Delete</button></div>
</form>
<%} else{
%>
<h2>No Contact are Present</h2>
<%} %>
</div>
<script>
let flage=0
let btn=  document.getElementById("btndelete")//for single elements

btn.addEventListener("click",function(){
event.preventDefault()//prevent from Form Submission
	/* alert("hello") */

//only check box case
 let checkBoxArray= document.getElementsByName("chk")//for multiple same elements
 
 for(let i=0;i<checkBoxArray.length;i++)
	 {

	 if(checkBoxArray[i].checked==true)
		 {
           flage=1
           break;
		 }

	 
	 }//for close
	 
	 if(flage==1)
		 document.forms[0].submit()
		 else
			 alert("Please Select atleast one checkbox to delete Feedback")

})


</script>



<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz"crossorigin="anonymous"></script>
</body>
</html>