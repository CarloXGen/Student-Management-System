package com.smartfee.util;

import java.util.Properties;
import javax.mail.*;
import javax.mail.internet.*;

public class EmailUtil {

    private static String getSmtpEmail() {
        String email = System.getenv("SMTP_EMAIL");
        if (email == null || email.trim().isEmpty()) {
            email = "rajjrana81@gmail.com"; // default fallback
        }
        return email;
    }

    private static String getSmtpPassword() {
        String pwd = System.getenv("SMTP_PASSWORD");
        if (pwd == null || pwd.trim().isEmpty()) {
            pwd = "Go0g!e@81"; // default fallback / app password
        }
        return pwd;
    }

    public static void sendEmail(String to, String subject, String messageText) {
        final String from = getSmtpEmail();
        final String password = getSmtpPassword();

        Properties props = new Properties();
        props.put("mail.smtp.host", "smtp.gmail.com");
        props.put("mail.smtp.port", "587");
        props.put("mail.smtp.auth", "true");
        props.put("mail.smtp.starttls.enable", "true");
        props.put("mail.smtp.ssl.protocols", "TLSv1.2");

        Session session = Session.getInstance(props,
            new Authenticator() {
                protected PasswordAuthentication getPasswordAuthentication() {
                    return new PasswordAuthentication(from, password);
                }
            });

        try {
            Message message = new MimeMessage(session);
            message.setFrom(new InternetAddress(from));
            message.setRecipients(
                Message.RecipientType.TO,
                InternetAddress.parse(to)
            );
            message.setSubject(subject);
            message.setText(messageText);

            Transport.send(message);
            System.out.println("Email Sent Successfully to " + to + " ✅");

        } catch (Exception e) {
            System.err.println("⚠️ Email sending failed: " + e.getMessage() + ". Check your SMTP credentials or network settings.");
            e.printStackTrace();
        }
    }
    
    public static void sendEmailWithAttachment(String to, String subject, String messageText, String filePath) {
        final String from = getSmtpEmail();
        final String password = getSmtpPassword();

        Properties props = new Properties();
        props.put("mail.smtp.host", "smtp.gmail.com");
        props.put("mail.smtp.port", "587");
        props.put("mail.smtp.auth", "true");
        props.put("mail.smtp.starttls.enable", "true");
        props.put("mail.smtp.ssl.protocols", "TLSv1.2");

        Session session = Session.getInstance(props,
            new Authenticator() {
                protected PasswordAuthentication getPasswordAuthentication() {
                    return new PasswordAuthentication(from, password);
                }
            });

        try {
            Message message = new MimeMessage(session);
            message.setFrom(new InternetAddress(from));
            message.setRecipients(Message.RecipientType.TO,
                    InternetAddress.parse(to));
            message.setSubject(subject);

            MimeBodyPart textPart = new MimeBodyPart();
            textPart.setText(messageText);

            MimeBodyPart filePart = new MimeBodyPart();
            filePart.attachFile(new java.io.File(filePath));

            Multipart multipart = new MimeMultipart();
            multipart.addBodyPart(textPart);
            multipart.addBodyPart(filePart);

            message.setContent(multipart);

            Transport.send(message);
            System.out.println("Email with Attachment Sent Successfully to " + to + " ✅");

        } catch (Exception e) {
            System.err.println("⚠️ Email sending with attachment failed: " + e.getMessage());
            e.printStackTrace();
        }
    }
}