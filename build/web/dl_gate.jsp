<%-- 
    Document   : dl_gate
    Created on : 08-Jun-2024, 9:31:14 am
    Author     : User
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>YMS Gate</title>
        <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f2f2f2;
            margin: 0;
            padding: 0;
        }
        .container {
            width: 80%;
            margin: 50px auto;
            background-color: #fff;
            padding: 20px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
        }
        h2 {
            text-align: center;
            color: #333;
        }
        form {
            display: flex;
            flex-direction: column;
        }
        label {
            margin-top: 10px;
        }
        input, button {
            padding: 10px;
            margin-top: 5px;
            font-size: 16px;
        }
        button {
            margin-top: 20px;
            background-color: #f44336;
            color: white;
            border: none;
            cursor: pointer;
        }
        button:hover {
            background-color: #d32f2f;
        }
    </style>
    </head>
    <body>
       <div class="container">
        <h2>Delete Gate Movement Record</h2>
        <form action="del_gate" method="post">
            <label for="movement_id">Movement ID:</label>
            <input type="text" id="movement_id" name="movement_id" required>
            <button type="submit">Delete Record</button>
        </form>
         <a href="gateman1.jsp">Go back</a>
    </body>
</html>
