<%@ include file="adminHeader.jsp"%>
<%@ page import= "com.bean.OwnerBean"%>
<%@ page import= "com.dao.OwnerDAO"%>
	
	
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
<% 
	int OnrId=Integer.parseInt(request.getParameter("OnrId"));
	OwnerBean ownerBean= new OwnerBean();
	ownerBean.setOwnerId(OnrId);
	
	OwnerBean ownerEditBean= new OwnerBean();
	ownerEditBean=OwnerDAO.fetchOwnerById(ownerBean);
%>
<div class="form-container">
<form name="ownerEdit" method="post" action="ownerEditAction.jsp">

    <input type="hidden" name="OnrId" value="<%=ownerEditBean.getOwnerId()%>" />

    <label>Owner Name</label>
    <input name="fullName" type="text" value="<%=ownerEditBean.getFullName()%>" />

    <label>Phone Number</label>
    <input name="phoneNo" type="text" value="<%=ownerEditBean.getPhoneNo()%>" />

    <label>Address</label>
    <input name="address" type="text" value="<%=ownerEditBean.getAddress()%>" />

    <label>Aadhar Number</label>
    <input name="aadharNo" type="text" value="<%=ownerEditBean.getAadharNo()%>" />

    <input type="submit" value="UPDATE" />

</form>
</div>


<%@ include file="../footer.html"%>