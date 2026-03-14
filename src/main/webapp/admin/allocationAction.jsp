<%@ page import="com.bean.AllocationBean"%>
<%@ page import="com.dao.AllocationDAO"%>

<%
try {
    int ownerId = Integer.parseInt(request.getParameter("ownerId"));
    int vehicleId = Integer.parseInt(request.getParameter("vehicleId"));
    int driverId = Integer.parseInt(request.getParameter("driverId"));
    String location = request.getParameter("location").trim();
    String officer = request.getParameter("officer").trim();

    // 1. Check if driver is already allocated
    if (AllocationDAO.isDriverAllocated(driverId)) {
        response.sendRedirect("allocation.jsp?v=1");
        return; // Stops ALL remaining code from executing.
        
  //suppose driver is already allocated.
//If you do not write return, then:
//Code will continue executing,INSERT operation will still run,Driver will be allocated again,Wrong data will be saved
    }

    
    
    // 2. Check if vehicle already has a driver
    if (AllocationDAO.isVehicleAllocated(vehicleId)) {
        response.sendRedirect("allocation.jsp?v=2");
        return;
    }

    // 3. Prepare Bean
    AllocationBean ab = new AllocationBean();
    ab.setVehicleId(vehicleId);
    ab.setDriverId(driverId);
    ab.setLocationName(location);
    ab.setAssignedOfficer(officer);

    // 4. Insert
    boolean flag = AllocationDAO.insertAllocation(ab);

    if (flag)
        response.sendRedirect("allocation.jsp?v=4");
    else
        response.sendRedirect("allocation.jsp?v=3");

} catch(Exception e) {
    response.sendRedirect("allocation.jsp?v=3");
    System.out.println("failed");
}
%>
