package com.smartfee.util;

import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;

public class CheckDB {
    public static void main(String[] args) {
        try (Connection con = DBConnection.getConnection()) {
            if (con == null) {
                System.out.println("Connection failed ❌");
                return;
            }
            Statement stmt = con.createStatement();
            System.out.println("=== TABLES ===");
            ResultSet rs = stmt.executeQuery("show tables");
            while (rs.next()) {
                System.out.println("Table: " + rs.getString(1));
            }
            
            System.out.println("=== student columns ===");
            try {
                rs = stmt.executeQuery("describe student");
                while (rs.next()) {
                    System.out.println("Col: " + rs.getString(1) + " (" + rs.getString(2) + ")");
                }
            } catch (Exception ex) {
                System.out.println("student table query failed: " + ex.getMessage());
            }

            System.out.println("=== users columns ===");
            try {
                rs = stmt.executeQuery("describe users");
                while (rs.next()) {
                    System.out.println("Col: " + rs.getString(1) + " (" + rs.getString(2) + ")");
                }
            } catch (Exception ex) {
                System.out.println("users table query failed: " + ex.getMessage());
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
