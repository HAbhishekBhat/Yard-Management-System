<%-- 
    Document   : edit_user
    Created on : 07-Jun-2024, 5:30:48 pm
    Author     : User
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Manage User</title>
    </head>
    <body>
         <h2>Update/Delete User</h2>
    <form action="supdateDelete1" method="post">
        <table border="1">
            <tr>
                <th>Username</th>
                <th>Password</th>
                <th>Email</th>
                <th>Role</th>
                <th>Action</th>
            </tr>
            <tr>
                <td><input type="text" name="username"></td>
                <td><input type="password" name="newPassword"></td>
                <td><input type="text" name="email"></td>
                <td><input type="text" name="role"></td>
                <td>
                    <input type="submit" name="update" value="Update">
                    <input type="submit" name="delete" value="Delete">
                </td>
            </tr>
        </table>
    </form>
          <a href="manage_user.jsp">Go back</a>
    </body>
</html>
