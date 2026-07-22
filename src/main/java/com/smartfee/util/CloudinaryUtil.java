package com.smartfee.util;

import com.cloudinary.Cloudinary;
import com.cloudinary.utils.ObjectUtils;
import org.springframework.web.multipart.MultipartFile;
import java.io.File;
import java.io.FileOutputStream;
import java.util.Map;

public class CloudinaryUtil {
    private static Cloudinary cloudinary;

    static {
        try {
            cloudinary = new Cloudinary(ObjectUtils.asMap(
                "cloud_name", "dcdxmszpa",
                "api_key", "916988894899861",
                "api_secret", "rxdx3R4xyfnYzY1-WnO7Us3PGcM"
            ));
        } catch (Exception e) {
            System.err.println("❌ Failed to initialize Cloudinary Client: " + e.getMessage());
            e.printStackTrace();
        }
    }

    public static String uploadFile(MultipartFile file) {
        if (file == null || file.isEmpty()) {
            return null;
        }
        try {
            // Create a temporary file in the JVM's temp directory
            File tempFile = File.createTempFile("upload_", "_" + file.getOriginalFilename());
            try (FileOutputStream fos = new FileOutputStream(tempFile)) {
                fos.write(file.getBytes());
            }

            // Upload to Cloudinary
            Map uploadResult = cloudinary.uploader().upload(tempFile, ObjectUtils.emptyMap());
            
            // Clean up the temp file
            tempFile.delete();

            // Return secure URL of uploaded photo
            return (String) uploadResult.get("secure_url");
        } catch (Exception e) {
            System.err.println("❌ Cloudinary upload failed: " + e.getMessage());
            e.printStackTrace();
            return null;
        }
    }
}
