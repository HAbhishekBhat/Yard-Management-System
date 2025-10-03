<%-- 
    Document   : del_veh
    Created on : 07-Jun-2024, 7:53:00 pm
    Author     : User
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>delete Page</title>
    </head>
    <body>
         <h2>Delete Vehicle Registration</h2>
    <form action="regv3" method="post">
        <label for="id">Vehicle ID:</label>
        <input type="text" id="id" name="id" required>
        <input type="submit" value="Delete">
    </form>
         <a href="AH.jsp">Go Back</a>
    </body>
</html>
