<%-- 
    Document   : del_veh
    Created on : 07-Jun-2024, 7:34:11 pm
    Author     : User
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Delete Vehicle Record</title>
    </head>
    <body>
        <h2>Delete Vehicle Registration</h2>
    <form action="regv3" method="post">
        <label for="id">Vehicle ID:</label>
        <input type="text" id="id" name="id" required>
        <input type="submit" value="Delete">
    </form>
    </body>
</html>
