<%-- 
    Document   : cdel
    Created on : 09-Jun-2024, 6:01:36 pm
    Author     : User
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Delete Record</title>
        <style>
        .container {
            width: 50%;
            margin: auto;
            padding: 20px;
            border: 1px solid #ccc;
            border-radius: 10px;
        }
        h2 {
            text-align: center;
        }
        form {
            display: flex;
            flex-direction: column;
        }
        label, input {
            margin-bottom: 10px;
        }
        input[type="submit"] {
            align-self: center;
            padding: 10px 20px;
            background-color: #f44336;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }
    </style>
    </head>
    <body>
       <div class="container">
        <h2>Delete Container Record</h2>
        <form action="c_del1" method="post">
            <label for="container_id">Container ID:</label>
            <input type="text" id="container_id" name="container_id" required>
            <input type="submit" value="Delete">
        </form>
    </div>
        <a href="AH.jsp">Go Back</a>
    </body>
</html>
