package com.smartfee.util;

import java.sql.Connection;
import java.sql.Statement;

public class UpdateSchema {
    public static void main(String[] args) {
        try (Connection con = DBConnection.getConnection()) {
            if (con == null) {
                System.out.println("Connection failed ❌");
                return;
            }
            Statement stmt = con.createStatement();

            System.out.println("Applying database schema alterations...");

            // Alter student table to add photo_url
            try {
                stmt.executeUpdate("ALTER TABLE student ADD COLUMN photo_url VARCHAR(500) DEFAULT NULL");
                System.out.println("Column photo_url added to student table ✅");
            } catch (Exception e) {
                System.out.println("photo_url column might already exist: " + e.getMessage());
            }

            // Alter users table to add facultyId
            try {
                stmt.executeUpdate("ALTER TABLE users ADD COLUMN facultyId VARCHAR(255) DEFAULT NULL");
                System.out.println("Column facultyId added to users table ✅");
            } catch (Exception e) {
                System.out.println("facultyId column might already exist: " + e.getMessage());
            }

            System.out.println("Schema update complete! 🚀");
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
