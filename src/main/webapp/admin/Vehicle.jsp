<%@ include file="adminHeader.jsp"%>
    
    <%@ page import= "com.bean.OwnerBean"%>
	<%@ page import= "com.dao.OwnerDAO"%>
	<%@ page import= "java.util.List"%>
	<%@ page import= "java.util.ArrayList"%>
	
	<%
String v = request.getParameter("v");
String caption = "";

if (v != null) {
    if (v.equals("1")) caption = "Already Exist!";
    else if (v.equals("2")) caption = "Inserted Successfully!";
    else if (v.equals("3")) caption = "OOPS! Please try again!";
    else if (v.equals("4")) caption = "Updated Successfully!";
    else if (v.equals("5")) caption = "Deleted Successfully!";
}


List<OwnerBean> ownerlst=OwnerDAO.listOwners();
 session.setAttribute("owners", ownerlst);





%>
    
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>:: Owner ::</title>

<script>
	function valForm() {
		if (document.vehicle.OwnerId.value == "") {
		    alert("Please select an Owner");
		    return false;
		}
		if (document.vehicle.VehicleNo.value== "") {
			alert("Please enter Vehicle No");
			return false;
		}
		if (document.vehicle.VehicleName.value== "") {
			alert("Please enter Vehicle Name");
			return false;
		}
		
		if (document.vehicle.VehicleType.value== "") {
			alert("Please enter Vehicle Type");
			return false;
		}
		
		return true;
	}
</script>

</head>

<body>

	
	<div class="form-container">

    <h1>Vehicle Details</h1>

    <form name="vehicle" method="post" action="vehicleAction.jsp" onsubmit="return valForm()">

        <label>Select Owner</label>
        <select name="OwnerId">
        
        <!-- <select name="OwnerId">
   	 <option value="1">Basil</option>
	</select> -->
            <option value="">-- Select Owner --</option>

            <%
                List<OwnerBean> owners = (List<OwnerBean>) session.getAttribute("owners");
                for (OwnerBean ob : owners) {
            %>
                <option value="<%= ob.getOwnerId() %>"><%= ob.getFullName() %></option>
            <%
                }
            %>
        </select>

        <label>Vehicle No</label>
        <input type="text" name="VehicleNo">

        <label>Vehicle Name</label>
        <input type="text" name="VehicleName">

        <label>Vehicle Type</label>
        <input type="text" name="VehicleType">

        <input type="submit" value="SAVE">
    </form>

    <div class="alert-msg"><%= caption %></div>

</div>



	

<%@ include file="../footer.html"%>
