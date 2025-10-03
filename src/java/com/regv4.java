/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com;

import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.sql.Timestamp;

/**
 *
 * @author User
 */
public class regv4 extends HttpServlet {

    /**
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code>
     * methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            /* TODO output your page here. You may use following sample code. */
           String jdbcURL = "jdbc:mysql://localhost:3306/mysql";
        String dbUser = "root";
        String dbPassword = "root123";

        response.setContentType("text/html");
       
        out.println("<html><head><title>Vehicle Registration Records</title></head><body>");
        out.println("<div class='container'>");
        out.println("<h2>Vehicle Registration Records</h2>");
        out.println("<table>");
        out.println("<tr><th>ID</th><th>Vehicle Make</th><th>Vehicle Model</th><th>Vehicle Year</th><th>License Plate</th><th>Engine Number</th><th>Chassis Number</th><th>Owner's Name</th><th>Owner's Email</th><th>Owner's Phone</th><th>Registration Date</th></tr>");

        String sql = "SELECT * FROM test2";

         try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            try (Connection connection = DriverManager.getConnection(jdbcURL, dbUser, dbPassword);
                 Statement statement = connection.createStatement();
                 ResultSet resultSet = statement.executeQuery(sql)) {

                while (resultSet.next()) {
                    int id = resultSet.getInt("id");
                    String vehicleMake = resultSet.getString("vehicle_make");
                    String vehicleModel = resultSet.getString("vehicle_model");
                    String vehicleYear = resultSet.getString("vehicle_year");
                    String licensePlate = resultSet.getString("license_plate");
                    String engineNumber = resultSet.getString("engine_number");
                    String chassisNumber = resultSet.getString("chassis_number");
                    String ownerName = resultSet.getString("owner_name");
                    String ownerEmail = resultSet.getString("owner_email");
                    String ownerPhone = resultSet.getString("owner_phone");
                    Timestamp registrationDate = resultSet.getTimestamp("registration_date");

                    out.println("<tr>");
                    out.println("<td>" + id + "</td>");
                    out.println("<td>" + vehicleMake + "</td>");
                    out.println("<td>" + vehicleModel + "</td>");
                    out.println("<td>" + vehicleYear + "</td>");
                    out.println("<td>" + licensePlate + "</td>");
                    out.println("<td>" + engineNumber + "</td>");
                    out.println("<td>" + chassisNumber + "</td>");
                    out.println("<td>" + ownerName + "</td>");
                    out.println("<td>" + ownerEmail + "</td>");
                    out.println("<td>" + ownerPhone + "</td>");
                    out.println("<td>" + registrationDate + "</td>");
                    out.println("</tr>");
                }
            }
        } catch (ClassNotFoundException ex) {
            ex.printStackTrace();
            out.println("<tr><td colspan='11'>Error: MySQL JDBC Driver not found.</td></tr>");
        } catch (SQLException ex) {
            ex.printStackTrace();
            out.println("<tr><td colspan='11'>Error retrieving records: " + ex.getMessage() + "</td></tr>");
        }

        out.println("</table>");
        out.println("</div>");
        out.println("</body></html>");
        }
    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
