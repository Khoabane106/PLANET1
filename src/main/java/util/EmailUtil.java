package util;

import java.util.Properties;

import javax.mail.*;
import javax.mail.internet.*;

public class EmailUtil {

    private static final String EMAIL =
            "khotsopule0@gmail.com";

    private static final String PASSWORD =
            "scqp fvmd pdxx xjql";

    public static void sendEmail(
            String recipient,
            String subject,
            String messageText) {

        Properties props = new Properties();

        props.put("mail.smtp.auth", "true");

        props.put(
                "mail.smtp.starttls.enable",
                "true"
        );

        props.put(
                "mail.smtp.host",
                "smtp.gmail.com"
        );

        props.put(
                "mail.smtp.port",
                "587"
        );

        Session session = Session.getInstance(
                props,

                new javax.mail.Authenticator() {

                    protected PasswordAuthentication
                    getPasswordAuthentication() {

                        return new PasswordAuthentication(
                                EMAIL,
                                PASSWORD
                        );
                    }
                }
        );

        try {

            Message message =
                    new MimeMessage(session);

            message.setFrom(
                    new InternetAddress(EMAIL)
            );

            message.setRecipients(
                    Message.RecipientType.TO,

                    InternetAddress.parse(recipient)
            );

            message.setSubject(subject);

            message.setText(messageText);

            Transport.send(message);

            System.out.println(
                    "EMAIL SENT SUCCESSFULLY"
            );

        } catch (Exception e) {

            System.out.println(
                    "EMAIL FAILED"
            );

           System.out.println(e.getMessage());
e.printStackTrace();
        }
    }
}