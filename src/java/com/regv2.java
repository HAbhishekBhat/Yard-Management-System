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
import java.sql.PreparedStatement;
import java.sql.SQLException;

/**
 *
 * @author User
 */
public class regv2 extends HttpServlet {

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

        String vehicleMake = request.getParameter("vehicle_make");
        String vehicleModel = request.getParameter("vehicle_model");
        String vehicleYear = request.getParameter("vehicle_year");
        String licensePlate = request.getParameter("license_plate");
        String engineNumber = request.getParameter("engine_number");
        String chassisNumber = request.getParameter("chassis_number");
        String ownerName = request.getParameter("owner_name");
        String ownerEmail = request.getParameter("owner_email");
        String ownerPhone = request.getParameter("owner_phone");
        int id = Integer.parseInt(request.getParameter("id"));

        StringBuilder sql = new StringBuilder("UPDATE test2 SET ");
        if (vehicleMake != null && !vehicleMake.isEmpty()) sql.append("vehicle_make = ?, ");
        if (vehicleModel != null && !vehicleModel.isEmpty()) sql.append("vehicle_model = ?, ");
        if (vehicleYear != null && !vehicleYear.isEmpty()) sql.append("vehicle_year = ?, ");
        if (licensePlate != null && !licensePlate.isEmpty()) sql.append("license_plate = ?, ");
        if (engineNumber != null && !engineNumber.isEmpty()) sql.append("engine_number = ?, ");
        if (chassisNumber != null && !chassisNumber.isEmpty()) sql.append("chassis_number = ?, ");
        if (ownerName != null && !ownerName.isEmpty()) sql.append("owner_name = ?, ");
        if (ownerEmail != null && !ownerEmail.isEmpty()) sql.append("owner_email = ?, ");
        if (ownerPhone != null && !ownerPhone.isEmpty()) sql.append("owner_phone = ?, ");
        sql.delete(sql.length() - 2, sql.length());
        sql.append(" WHERE id = ?");

        try {
            // Load the MySQL JDBC driver
            Class.forName("com.mysql.cj.jdbc.Driver");

            // Establish a connection
            try (Connection connection = DriverManager.getConnection(jdbcURL, dbUser, dbPassword);
                 PreparedStatement statement = connection.prepareStatement(sql.toString())) {

                int index = 1;
                if (vehicleMake != null && !vehicleMake.isEmpty()) statement.setString(index++, vehicleMake);
                if (vehicleModel != null && !vehicleModel.isEmpty()) statement.setString(index++, vehicleModel);
                if (vehicleYear != null && !vehicleYear.isEmpty()) statement.setString(index++, vehicleYear);
                if (licensePlate != null && !licensePlate.isEmpty()) statement.setString(index++, licensePlate);
                if (engineNumber != null && !engineNumber.isEmpty()) statement.setString(index++, engineNumber);
                if (chassisNumber != null && !chassisNumber.isEmpty()) statement.setString(index++, chassisNumber);
                if (ownerName != null && !ownerName.isEmpty()) statement.setString(index++, ownerName);
                if (ownerEmail != null && !ownerEmail.isEmpty()) statement.setString(index++, ownerEmail);
                if (ownerPhone != null && !ownerPhone.isEmpty()) statement.setString(index++, ownerPhone);
                statement.setInt(index, id);

                int rowsUpdated = statement.executeUpdate();
                if (rowsUpdated > 0) {
                    response.getWriter().println("Vehicle record updated successfully!");
                } else {
                    response.getWriter().println("Vehicle record not found.");
                }
            } catch (SQLException ex) {
                ex.printStackTrace();
                response.getWriter().println("Error updating record: " + ex.getMessage());
            }
        } catch (ClassNotFoundException ex) {
            ex.printStackTrace();
            response.getWriter().println("MySQL JDBC Driver not found.");

        
        }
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
