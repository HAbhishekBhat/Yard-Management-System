<%-- 
    Document   : g_ins1
    Created on : 08-Jun-2024, 9:23:21 am
    Author     : User
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>YMS Insert Gate</title>
        <style>
        table, th, td {
          border: 1px solid black;
          border-collapse: collapse;
        }
    </style>
    </head>
    <body>
        <h1>Gate Management System</h1>

        <h2>Gate Selection</h2>
        <form action="gate_in1" method="post">
          <label for="gate">Select Gate:</label>
          <select id="gate" name="gate" required>
            <option value="">Select Gate</option>
            <option value="Gate 1">Gate 1</option>
            <option value="Gate 2">Gate 2</option>
          </select>
        </form>

        <h2>Vehicle/Container Movement</h2>
        <form action="gate_in1" method="post">
          <table>
            <tr>
              <th>Movement Type</th>
              <td>
                <select name="movementType" required>
                  <option value="">Select Type</option>
                  <option value="Entry">Entry</option>
                  <option value="Exit">Exit</option>
                </select>
              </td>
            </tr>
            <tr>
              <th>Vehicle ID</th>
              <td><input type="text" name="vehicleId" required></td>
            </tr>
            <tr>
              <th>Vehicle Type</th>
              <td>
                <select name="vehicleType" required>
                  <option value="">Select Type</option>
                  <option value="Car">Car</option>
                  <option value="Truck">Truck</option>
                  <option value="Container">Container</option>
                </select>
              </td>
            </tr>
            <tr>
              <th>Driver Name</th>
              <td><input type="text" name="driverName"></td>
            </tr>
            <tr>
              <th>Container Number (if applicable)</th>
              <td><input type="text" name="containerNumber"></td>
            </tr>
            <tr>
              <th>Entry/Exit Time</th>
              <td><input type="datetime-local" name="movementTime" ></td> </tr>
            <tr>
              <td></td>
              <td><button type="submit">Record Movement</button></td>
            </tr>
          </table>
        </form>
        <a href="gateman1.jsp">Go back</a>
    </body>
</html>
