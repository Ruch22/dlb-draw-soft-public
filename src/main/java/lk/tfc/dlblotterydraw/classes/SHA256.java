package lk.tfc.dlblotterydraw.classes;

import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;

public class SHA256 {
    
    private static final org.slf4j.Logger log = org.slf4j.LoggerFactory.getLogger(SHA256.class);
    
    public String getFileChecksum(String filename){
        try {
            MessageDigest digest = MessageDigest.getInstance("SHA-256");

            try (FileInputStream is = new FileInputStream(new File(filename))) {

                byte[] buffer = new byte[8192];
                int bytesRead;

                while ((bytesRead = is.read(buffer)) != -1) {
                    digest.update(buffer, 0, bytesRead);
                }
            }

            byte[] hashBytes = digest.digest();

            StringBuilder sb = new StringBuilder();
            for (byte b : hashBytes) {
                sb.append(String.format("%02x", b));
            }

            return sb.toString();

        } catch (NoSuchAlgorithmException | IOException e) {
            log.error("Error generating SHA-256 checksum for file: {}", filename, e);
            throw new RuntimeException("Checksum generation failed for file: " + filename, e);
        }
    }
}
