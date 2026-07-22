package com.smartfee.util;

import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

public class UpdateSchemaWithKill {
    public static void main(String[] args) {
        try (Connection con = DBConnection.getConnection()) {
            if (con == null) {
                System.out.println("Connection failed ❌");
                return;
            }
            Statement stmt = con.createStatement();

            // Find current connection ID
            long myId = -1;
            ResultSet rs = stmt.executeQuery("SELECT CONNECTION_ID()");
            if (rs.next()) {
                myId = rs.getLong(1);
            }
            System.out.println("My connection ID: " + myId);

            // Fetch other connections
            List<Long> threadIdsToKill = new ArrayList<>();
            rs = stmt.executeQuery("show processlist");
            while (rs.next()) {
                long id = rs.getLong("Id");
                String db = rs.getString("db");
                String command = rs.getString("Command");
                if (id != myId && "smartfee".equalsIgnoreCase(db) && !"Binlog Dump".equals(command)) {
                    threadIdsToKill.add(id);
                }
            }

            // Kill other connections
            System.out.println("Found " + threadIdsToKill.size() + " other connections. Killing them...");
            for (long id : threadIdsToKill) {
                try {
                    stmt.execute("KILL " + id);
                    System.out.println("Killed connection: " + id + " ✅");
                } catch (Exception ex) {
                    System.out.println("Could not kill connection " + id + ": " + ex.getMessage());
                }
            }

            // Apply schema alterations
            System.out.println("Applying database schema alterations...");

            // Alter student table to add photo_url
            try {
                stmt.executeUpdate("ALTER TABLE student ADD COLUMN photo_url VARCHAR(500) DEFAULT NULL");
                System.out.println("Column photo_url added to student table ✅");
            } catch (Exception e) {
                System.out.println("photo_url column status: " + e.getMessage());
            }

            // Alter users table to add facultyId
            try {
                stmt.executeUpdate("ALTER TABLE users ADD COLUMN facultyId VARCHAR(255) DEFAULT NULL");
                System.out.println("Column facultyId added to users table ✅");
            } catch (Exception e) {
                System.out.println("facultyId column status: " + e.getMessage());
            }

            System.out.println("Schema update complete! 🚀");
            
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
