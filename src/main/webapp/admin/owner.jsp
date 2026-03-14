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
%>
    
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>:: Owner ::</title>

<script>
	function valForm() {
		if (document.owner.OwnerName.value== "") {
			alert("Please enter Owner name");
			return false;
		}
		if (document.owner.OwnerPhone.value== "") {
			alert("Please enter Phone No");
			return false;
		}
		if (isNaN(document.owner.OwnerPhone.value)) {
			alert("Please enter a valid numeric Phone No");
			return false;
		}
		if (document.owner.OwnerAddress.value== "") {
			alert("Please enter Address");
			return false;
		}
		if (document.owner.OwnerAadhar.value== "") {
			alert("Please enter Aadhar No");
			return false;
		}
		return true;
	}
</script>

</head>

<body>

	
	<div class="form-container">

    <h1>Owner Details</h1>

    <form name="owner" method="post" action="ownerAction.jsp">

        <label>Owner Name</label>
        <input type="text" name="OwnerName">

        <label>Phone Number</label>
        <input type="text" name="OwnerPhone">

        <label>Address</label>
        <input type="text" name="OwnerAddress">

        <label>Aadhar Number</label>
        <input type="text" name="OwnerAadhar">

        <label>Username</label>
        <input type="text" name="username">

        <label>Password</label>
        <input type="text" name="password">

        <input type="submit" value="SAVE" onclick="return valForm()">

    </form>

    <div class="alert-msg"><%= caption %></div>

</div>


	

<%@ include file="../footer.html"%>
