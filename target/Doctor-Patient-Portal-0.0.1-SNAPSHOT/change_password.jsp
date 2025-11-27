<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@page import="com.hms.entity.User"%>
<%@page isELIgnored="false"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Change Password</title>
<%@include file="component/allcss.jsp"%>

<!-- Custom CSS for this page -->
<style type="text/css">
.my-card {
    box-shadow: 0px 0px 10px 1px maroon;
}
</style>
<!-- End of Custom CSS for this page -->

</head>
<body>
    <%@include file="component/navbar.jsp"%>

    <%
        // Redirect to login page if user is not logged in
        Object sessionUserObj = session.getAttribute("userObj");
        if (sessionUserObj == null) {
            response.sendRedirect("user_login.jsp");
        }
    %>

    <div class="container p-4">
        <div class="row">
            <div class="col-md-4 offset-md-4">
                <div class="card my-card">

                    <div class="card-body">
                        <p class="fs-3 text-center myP-color">Change Password</p>

                        <!-- Display success message -->
                        <%
                            String successMsg = (String) session.getAttribute("successMsg");
                            if (successMsg != null && !successMsg.isEmpty()) {
                        %>
                            <p class="text-center text-success fs-5"><%= successMsg %></p>
                        <%
                                session.removeAttribute("successMsg");
                            }
                        %>

                        <!-- Display error message -->
                        <%
                            String errorMsg = (String) session.getAttribute("errorMsg");
                            if (errorMsg != null && !errorMsg.isEmpty()) {
                        %>
                            <p class="text-center text-danger fs-5"><%= errorMsg %></p>
                        <%
                                session.removeAttribute("errorMsg");
                            }
                        %>

                        <form action="userChangePassword" method="post">
                            <div class="mb-3">
                                <label class="form-label">Enter New Password</label>
                                <input name="newPassword" type="password" placeholder="Enter new password"
                                    class="form-control" required="required">
                            </div>
                            <div class="mb-3">
                                <label class="form-label">Enter Old Password</label>
                                <input name="oldPassword" type="password" placeholder="Enter old password"
                                    class="form-control" required>
                            </div>
                            <input type="hidden" value="<%= ((User) sessionUserObj).getId() %>" name="userId">

                            <button type="submit" class="btn my-bg-color text-white col-md-12">Change Password</button>
                        </form>
                    </div>
                </div>

            </div>
        </div>
    </div>

</body>
</html>
