/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package lk.tfc.dlblotterydraw.classes;

import com.jcraft.jsch.ChannelSftp;
import com.jcraft.jsch.JSch;
import com.jcraft.jsch.Session;
import javax.swing.*;
import java.awt.event.ActionEvent;
import java.awt.event.ActionListener;
import java.io.FileOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.nio.file.AccessDeniedException;
import java.nio.file.DirectoryStream;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.Date;
import java.text.SimpleDateFormat;
import java.util.Vector;
import java.util.Map;
import java.util.HashMap;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.nio.file.Files;
import java.nio.file.NoSuchFileException;
import java.nio.file.StandardCopyOption;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;
import java.util.zip.ZipEntry;
import java.util.zip.ZipInputStream;
import javax.crypto.spec.SecretKeySpec;


public class SFTPDownloader {
    
    private static final org.slf4j.Logger log = org.slf4j.LoggerFactory.getLogger(SFTPDownloader.class);

    //private static final String SFTP_SERVER = "172.16.50.37";
    
    private static final int SFTP_PORT = 22;
    private static final String SFTP_USER = "toppan";
    //private static final String SFTP_PASSWORD = "ao{#PeEHRNxf0{y%";
    private static final String REMOTE_BASE_DIR = "/";
    
    //private static final String SECOND_SFTP_SERVER = "172.16.75.50";
    private static final int SECOND_SFTP_PORT = 22;
    private static final String SECOND_SFTP_USER = "toppan";
    //private static final String SECOND_SFTP_PASSWORD = "T94/`klI\"8&QN(g9";
    private static final String SECOND_REMOTE_BASE_DIR = "/upload/Verification Files/Draw Files/";
    
    String SFTP_SERVER = "";
    String SFTP_PASSWORD = "";
    String SECOND_SFTP_SERVER = "";
    String SECOND_SFTP_PASSWORD = "";
    String KP_MONDAY = "";
    String KP_TUESDAY = "";
    String KP_WEDNESDAY = "";
    String KP_THURSDAY = "";
    String KP_FRIDAY = "";
    String KP_SATURDAY = "";
    String KP_SUNDAY = "";
    String LW_MONDAY = "";
    String LW_TUESDAY = "";
    String LW_WEDNESDAY = "";
    String LW_THURSDAY = "";
    String LW_FRIDAY = "";
    String LW_SATURDAY = "";
    String LW_SUNDAY = "";
    String LOCAL_LW_DIR = "";
    String LOCAL_KP_DIR = "";
    String LOCAL_AGENT_DIR = "";
    String LOCAL_NOT_VALID_DIR = "";
    String TEMP_DIR = "";
    String TEMP_DIR2 = "";


    // Prefix mappings for file names
    private static final Map<String, String> LW_PREFIX_MAP = Map.of(
        "tuesday", "LWT",
        "wednesday", "LWW",
        "thursday", "LTH",
        "friday", "LWF",
        "saturday", "LSA",
        "sunday", "LWS",
        "monday", "LMO"
    );

    private static final Map<String, String> KP_PREFIX_MAP = Map.of(
        "tuesday", "KPT",
        "wednesday", "KPW",
        "thursday", "KTH",
        "friday", "KPF",
        "saturday", "KSA",
        "sunday", "KPS",
        "monday", "KPM"
    );
    Map<String, String> KP_ZIP_PASSWORD_MAP = Map.of(
//        "monday", "W9x~Y0y!Z1z@A2b`",
//        "tuesday", "C3d#E4f$G5g%H6h`",
//        "wednesday", "I7j^K8k&L9l*iM0n",
//        "thursday", "O1p(P2q)R3r-S4s`",
//        "friday", "T5u=V6v`|W7w{X8x",
//        "saturday", "Y9z}A0a:B1b;C2c`",
//        "sunday", "D3d<E4e>F5f?G6g`"
            
        "monday", KP_MONDAY,
        "tuesday", KP_TUESDAY,
        "wednesday", KP_WEDNESDAY,
        "thursday", KP_THURSDAY,
        "friday", KP_FRIDAY,
        "saturday", KP_SATURDAY,
        "sunday", KP_SUNDAY
    );
    Map<String, String> LW_ZIP_PASSWORD_MAP = Map.of(
//        "monday", "A1b!C2d@E3f#G4h`",
//        "tuesday", "I5j$K6l%M7n&O8p`",
//        "wednesday", "Q9r^S0t*U1v(W2x`",
//        "thursday", "Y3z)Z4a-B5c+C6d`",
//        "friday",  "E7f_D8g=H9hb|I0j",
//        "saturday", "K1l{M2m}N3n:P4o`",
//        "sunday" ,"Q5r<S6s>T7t;U8v`"
            
        "monday", LW_MONDAY,
        "tuesday", LW_TUESDAY,
        "wednesday", LW_WEDNESDAY,
        "thursday", LW_THURSDAY,
        "friday",  LW_FRIDAY,
        "saturday", LW_SATURDAY,
        "sunday" ,LW_SUNDAY
    );
    

    public void main(String[] args) {
    
        try {
            DbUtils utils = new DbUtils();
            List<String[]> rsConfig = utils.getConfig();
            
            for (String[] row : rsConfig){
                SFTP_SERVER = row[0];
                SFTP_PASSWORD = row[1];
                SECOND_SFTP_SERVER = row[2];
                SECOND_SFTP_PASSWORD = row[3];
                KP_MONDAY = row[4];
                KP_TUESDAY = row[5];
                KP_WEDNESDAY = row[6];
                KP_THURSDAY = row[7];
                KP_FRIDAY = row[8];
                KP_SATURDAY = row[9];
                KP_SUNDAY = row[10];
                LW_MONDAY = row[11];
                LW_TUESDAY = row[12];
                LW_WEDNESDAY = row[13];
                LW_THURSDAY = row[14];
                LW_FRIDAY = row[15];
                LW_SATURDAY = row[16];
                LW_SUNDAY = row[17];
                LOCAL_LW_DIR = row[18];
                LOCAL_KP_DIR = row[19];
                LOCAL_AGENT_DIR = row[20];
                LOCAL_NOT_VALID_DIR = row[21];
                TEMP_DIR = row[22];
                TEMP_DIR2 = row[23];
            }
            
            JFrame frame = new JFrame("SFTP Download");
            JButton button = new JButton("Download Files");
            
            button.addActionListener(new ActionListener() {
                @Override
                public void actionPerformed(ActionEvent e) {
                    new Thread(() -> {
                        try {
                            downloadFilesFromSFTP();
                            downloadAndUnzipSecondSFTP();
                            JOptionPane.showMessageDialog(frame, "Files downloaded and validated successfully!", "Success", JOptionPane.INFORMATION_MESSAGE);
                        } catch (Exception ex) {
                            JOptionPane.showMessageDialog(frame, "SFTP Access Error: " + ex.getMessage(), "Error", JOptionPane.ERROR_MESSAGE);
                        }
                    }).start();
                }
            });
            
            frame.setDefaultCloseOperation(JFrame.EXIT_ON_CLOSE);
            frame.getContentPane().add(button);
            frame.pack();
            frame.setVisible(true);
        } catch (Exception ex) {
            log.error("Error ", ex);
        }
    }

    public void downloadFilesFromSFTP() throws Exception {
        Session session = null;
        ChannelSftp channelSftp = null;

        try {
            // Clear all local directories before starting
            clearDirectory(TEMP_DIR);
            clearDirectory(LOCAL_LW_DIR);
            clearDirectory(LOCAL_KP_DIR);
            clearDirectory(LOCAL_AGENT_DIR);
            clearDirectory(LOCAL_NOT_VALID_DIR);

            // Create JSch object to get SFTP session
            String userHome = System.getProperty("user.home");
            String knownHostsPath = userHome + "/.ssh/known_hosts";

            JSch jsch = new JSch();            
            jsch.setKnownHosts(knownHostsPath);
            
            session = jsch.getSession(SFTP_USER, SFTP_SERVER, SFTP_PORT);
            session.setPassword(SFTP_PASSWORD);

            java.util.Properties config = new java.util.Properties();
            config.put("StrictHostKeyChecking", "yes");
            session.setConfig(config);

            // Connect to the SFTP server
            log.info("Connecting to SFTP server...");
            session.connect();
            log.info("Connected to SFTP server successfully!");

            // Open SFTP channel
            log.info("Opening SFTP channel...");
            channelSftp = (ChannelSftp) session.openChannel("sftp");
            channelSftp.connect();
            log.info("SFTP channel opened successfully!");
            
             String dateFolderName = new SimpleDateFormat("dd-MM-yyyy").format(new Date());
            //String dateFolderName = "04-03-2025";
            String remoteDir = REMOTE_BASE_DIR + dateFolderName + "/";
            log.info("Remote directory: " + remoteDir);

            try {
                channelSftp.cd(remoteDir);
            } catch (Exception e) {
                log.error("Remote directory not found ", e);
            }

            // List all files in SFTP
            log.info("Listing files in remote directory...");
            Vector<ChannelSftp.LsEntry> files = channelSftp.ls(".");
            if (files.isEmpty()) {
                throw new Exception("No files found in directory: " + remoteDir);
            }
            log.info("Files found: " + files.size());

            // Create local directories if they don't exist
            log.info("Creating local directories...");
            createLocalDirectories();
            log.info("Local directories created!");

            // Download files and validate checksums
            for (ChannelSftp.LsEntry entry : files) {
    if (!entry.getAttrs().isDir()) {
        String remoteFileName = entry.getFilename();
        
        // Skip checksum files from processing
        if (remoteFileName.endsWith("-CHECKSUM.TXT")) {
            log.info("Skipping checksum file: " + remoteFileName);
            continue;
        }

        log.info("Processing file: " + remoteFileName);
        SimpleDateFormat sdf = new SimpleDateFormat("ddMMyy");
         String formattedDate = sdf.format(new Date());
        //String formattedDate = "040325";

        // Validate file
        if (isValidFile(remoteFileName, formattedDate)) {
            log.info("File is valid: " + remoteFileName);

            // Download file to temporary directory
            String tempFilePath = TEMP_DIR + remoteFileName;
            log.info("Downloading file to temporary directory: " + tempFilePath);
            
            try (FileOutputStream outputStream = new FileOutputStream(tempFilePath)) {
                channelSftp.get(remoteFileName, outputStream);
                log.info("File downloaded to temporary directory: " + tempFilePath);
            } catch (Exception e) {
                throw new Exception("File downloaded faild : " + e.getMessage());
            }

            // Get correct checksum file name
            String checksumFileName;
            if (remoteFileName.equals(formattedDate + ".TXT")) {
                // Agent file checksum
                checksumFileName = formattedDate + "-CHECKSUM.TXT";
            } else {
                // LW/KP files checksum
                checksumFileName = remoteFileName.replace(".TXT", "-CHECKSUM.TXT");
            }
            log.info("Checksum file: " + checksumFileName);

            // Validate checksum
            log.info("Validating checksum for: " + remoteFileName);
            try (InputStream checksumInputStream = channelSftp.get(checksumFileName)) {
                String expectedChecksum = new String(checksumInputStream.readAllBytes()).trim().toLowerCase();
                SHA256 sha256 = new SHA256();
                String computedChecksum = sha256.getFileChecksum(tempFilePath).toLowerCase();
                            log.info("Expected checksum: " + expectedChecksum);
                            log.info("Computed checksum: " + computedChecksum);

       String targetDir = getTargetDirectoryForFile(remoteFileName, formattedDate);                        
    String targetFilePath = targetDir + remoteFileName;
    String invalidFilePath = LOCAL_NOT_VALID_DIR + remoteFileName;

    if (expectedChecksum.equals(computedChecksum)) {
        Path targetPath = Paths.get(targetFilePath);
        Files.createDirectories(targetPath.getParent()); // Ensure directory exists
        Files.copy(Paths.get(tempFilePath), targetPath, StandardCopyOption.REPLACE_EXISTING);
        File tempFile = new File(tempFilePath);
        tempFile.deleteOnExit();

        log.info("File moved to: " + targetFilePath);
    } else {
        Path invalidPath = Paths.get(invalidFilePath);
        Files.createDirectories(invalidPath.getParent()); // Ensure directory exists
        Files.copy(Paths.get(tempFilePath), invalidPath, StandardCopyOption.REPLACE_EXISTING);
        File tempFile = new File(tempFilePath);
        tempFile.deleteOnExit();

        log.info("Invalid file moved to: " + invalidFilePath);
    }
    clearDirectory(TEMP_DIR);
                        } catch (Exception e) {
                            log.info("Error reading checksum file: " + checksumFileName);
                            log.error("Error ", e);
                            JOptionPane.showMessageDialog(null, "Error reading checksum file: " + checksumFileName, "Error", JOptionPane.ERROR_MESSAGE);
                        }
                    } else {
                        log.info("File is invalid: " + remoteFileName);
                        JOptionPane.showMessageDialog(null, "File is invalid: " + remoteFileName, "Error", JOptionPane.ERROR_MESSAGE);
                    }
                }
            }

        } catch (Exception ex) {
            throw new Exception("SFTP Access Error: " + ex.getMessage());
        } finally {
            // Disconnect SFTP
            if (channelSftp != null) {
                channelSftp.disconnect();
                log.info("SFTP channel disconnected!");
            }
            if (session != null) {
                session.disconnect();
                log.info("SFTP session disconnected!");
            }
        }
    }

    // Helper methods

//    private static void clearDirectory(String directoryPath) {
//        File directory = new File(directoryPath);
//        if (directory.exists()) {
//            for (File file : directory.listFiles()) {
//                if (!file.isDirectory()) {
//                    file.delete();
//                }
//            }
//        }
//    }
    
    private static void clearDirectory(String dirPath) {
        Path dir;

        try {
            dir = Paths.get(dirPath).toRealPath(); // canonical + must exist
        } catch (IOException e) {
            log.warn("Invalid directory path: {}", dirPath, e);
            return;
        }

        if (!Files.isDirectory(dir)) {
            log.warn("Path is not a directory: {}", dir);
            return;
        }

        try (DirectoryStream<Path> stream = Files.newDirectoryStream(dir)) {

            for (Path file : stream) {

                if (Files.isRegularFile(file)) {

                    int retries = 3;
                    boolean deleted = false;

                    for (int i = 0; i < retries; i++) {
                        try {
                            Files.delete(file);
                            deleted = true;
                            break;

                        } catch (NoSuchFileException e) {
                            log.debug("File already deleted: {}", file);
                            deleted = true;
                            break;

                        } catch (AccessDeniedException e) {
                            log.warn("Access denied while deleting: {} (attempt {})", file, i + 1);

                            // still open somewhere — wait & retry
                            try {
                                Thread.sleep(100);
                            } catch (InterruptedException ie) {
                                Thread.currentThread().interrupt();
                                log.warn("Thread interrupted while waiting to retry delete: {}", file, ie);
                                break;
                            }

                        } catch (IOException e) {
                            log.error("Error deleting file: {}", file, e);
                            break;
                        }
                    }

                    if (!deleted) {
                        log.error("Failed to delete file after retries: {}", file);
                    }
                }
            }

        } catch (IOException e) {
            log.error("Error listing directory: {}", dir, e);
        }
    }

    private void createLocalDirectories() {
        new File(LOCAL_LW_DIR).mkdirs();
        new File(LOCAL_KP_DIR).mkdirs();
        new File(LOCAL_AGENT_DIR).mkdirs();
        new File(LOCAL_NOT_VALID_DIR).mkdirs();
        new File(TEMP_DIR).mkdirs();
        new File(TEMP_DIR2).mkdirs();
    }

    private static boolean isValidFile(String fileName, String fileDate) {
        // Check agent file
        if (fileName.equals(fileDate + ".TXT")) {
            log.info("Agent file detected: " + fileName);
            return true;
        }

        // Validate LW/KP files
        //String dayOfWeek = "tuesday"; // Hardcoded for testing
           String dayOfWeek=new SimpleDateFormat("EEEE").format(new Date()).toLowerCase();
        String filePrefix = fileName.substring(0, 1);
        String expectedPrefix = getPrefixForDay(dayOfWeek, filePrefix);
        log.info("Expected prefix: " + expectedPrefix);

        String filePrefixFromName = fileName.substring(0, 3);
        String fileDrawNumber = fileName.substring(3, 9);

        return filePrefixFromName.equals(expectedPrefix) && fileDrawNumber.equals(fileDate);
    }

    private static String getPrefixForDay(String day, String filePrefix) {
        if (filePrefix.equals("L")) {
            return LW_PREFIX_MAP.getOrDefault(day, "");
        } else if (filePrefix.equals("K")) {
            return KP_PREFIX_MAP.getOrDefault(day, "");
        }
        return "";
    }

    private String getTargetDirectoryForFile(String fileName, String drawNumber) {
        if (fileName.startsWith("L")) {
            return LOCAL_LW_DIR;
        } else if (fileName.startsWith("K")) {
            return LOCAL_KP_DIR;
        } else if (fileName.equals(drawNumber + ".TXT")) {
            return LOCAL_AGENT_DIR; // Agent file
        } else {
            return LOCAL_NOT_VALID_DIR; // Invalid file
        }
    }
    
    //printer file ftp
    public void downloadAndUnzipSecondSFTP() throws Exception {
    Session session = null;
    ChannelSftp channelSftp = null;

    try {
        // Connect to the second SFTP server
        JSch jsch = new JSch();
        session = jsch.getSession(SECOND_SFTP_USER, SECOND_SFTP_SERVER, SECOND_SFTP_PORT);
        session.setPassword(SECOND_SFTP_PASSWORD);

        java.util.Properties config = new java.util.Properties();
        config.put("StrictHostKeyChecking", "no");
        session.setConfig(config);

        log.info("Connecting to SFTP server...");
        session.connect();
        channelSftp = (ChannelSftp) session.openChannel("sftp");
        channelSftp.connect();
        log.info("Connected to SFTP server successfully!");


           String currentDate = new SimpleDateFormat("dd_MM_yyyy").format(new Date());
       String currentDateFolder = new SimpleDateFormat("yyyy/MMMM").format(new Date());
       String dayOfWeek = new SimpleDateFormat("EEEE").format(new Date()).toLowerCase();

        // Process both folders: LW Lagna Wasna and KP Kapruka
        String[] folders = {"LW Lagna Wasana", "KP Kapruka"};
        for (String folder : folders) {
            // Determine password map based on folder type
            Map<String, String> passwordMap;
            if (folder.startsWith("LW")) {
                passwordMap = LW_ZIP_PASSWORD_MAP;
            } else if (folder.startsWith("KP")) {
                passwordMap = KP_ZIP_PASSWORD_MAP;
            } else {
                throw new Exception("Invalid folder: " + folder);
            }

            // Construct remote directory path
           // String remoteDir = SECOND_REMOTE_BASE_DIR + folder + "/" + currentDateFolder + "/";
          //  System.out.println("Navigating to: " + remoteDir);
    
String remoteDir = SECOND_REMOTE_BASE_DIR + folder + "/" + currentDateFolder + "/";
//remoteDir = remoteDir.replace(" ", "\\ "); // Escape spaces for SFTP
log.info("Navigating to: " + remoteDir);

            try {
                 channelSftp.cd("/"); //root
                // Attempt to change  remote directory
                channelSftp.cd(remoteDir);
                log.info("Successfully changed to directory: " + remoteDir);

                // List all files 
                log.info("Listing files in directory: " + remoteDir);
                Vector<ChannelSftp.LsEntry> files = channelSftp.ls(".");
                boolean fileProcessed = false; // Flag to track if a file has been processed

                for (ChannelSftp.LsEntry entry : files) {
                    String fileName = entry.getFilename();
                    log.info("Found file: " + fileName);

                    // Check current date and is a zip file
                    if (fileName.contains(currentDate) && fileName.endsWith(".zip")) {
                        log.info("Found matching zip file: " + fileName);
                           
                         clearDirectory(TEMP_DIR2);
                        // Download the zip file
                        String tempZipFilePath = TEMP_DIR2 + fileName;
                        try (FileOutputStream outputStream = new FileOutputStream(tempZipFilePath)) {
                            channelSftp.get(fileName, outputStream);
                            log.info("Downloaded zip file to: " + tempZipFilePath);
                        }

                        // Download the corresponding HASHCODE_ TXT file
                        String hashFileName = "HASHCODE_" + fileName.replace(".zip", ".txt");
                        String tempHashFilePath = TEMP_DIR2 + hashFileName;
                        try (FileOutputStream hashOutputStream = new FileOutputStream(tempHashFilePath)) {
                            channelSftp.get(hashFileName, hashOutputStream);
                            log.info("Downloaded hash file to: " + tempHashFilePath);
                        }

                        // Get password for the current day and folder type
                        String password = passwordMap.get(dayOfWeek);
                        log.info("Password: " + password);

                        if (password == null) {
                            throw new Exception("No password found for day: " + dayOfWeek);
                        }
                         
                        

                        // Validate the hash file
                        validateHashFile(tempHashFilePath, tempZipFilePath);
                        log.info("Hash validation successful for file: " + tempZipFilePath);

                        //  target directory based on folder type
                        String targetDir;
                        if (folder.startsWith("LW")) {
                            targetDir = LOCAL_LW_DIR;
                        } else if (folder.startsWith("KP")) {
                            targetDir = LOCAL_KP_DIR;
                        } else {
                            throw new Exception("Invalid folder type: " + folder);
                        }
                               // Unzip and validate
                        
unzipFile(tempZipFilePath, password);
log.info("Unzipped successfully: " + tempZipFilePath);

// Extract the name of the zip file 
String zipFileName = new File(tempZipFilePath).getName();
String baseZipName = zipFileName.substring(0, zipFileName.lastIndexOf(".")); 

// Copy the unzipped files 
File unzippedDir = new File(TEMP_DIR2);
File[] unzippedFiles = unzippedDir.listFiles();

if (unzippedFiles != null) {
    for (File unzippedFile : unzippedFiles) {
        
        if (unzippedFile.isFile() && !unzippedFile.isHidden()) {
            // Check  file has the same name as the zip
            if (unzippedFile.getName().equals(baseZipName + ".txt")) {
                Path sourcePath = unzippedFile.toPath();
                Path targetPath = Paths.get(targetDir, unzippedFile.getName());

                try {
                    Files.copy(sourcePath, targetPath, StandardCopyOption.REPLACE_EXISTING);
                    log.info("Unzipped file copied to: " + targetPath);
                } catch (IOException e) {
                    log.info("Error copying file: " + unzippedFile.getName());
                    log.error("Error ", e);
                }
            } else {
                log.info("Skipped file: " + unzippedFile.getName());
            }
        }
    }
}

                          // Clean after copying
                            clearDirectory(TEMP_DIR2);
                        // Set the flag break loop
                        fileProcessed = true;
                        break;
                    }
                }

                // If a file was processed, skip to the next folder
                if (fileProcessed) {
                    log.info("Skipping to the next folder...");
                    continue;
                }
            } catch (Exception e) {
                log.info("Directory not found or inaccessible: " + remoteDir);
                log.error("Error: " + e.getMessage());
                continue; // Skip to the next folder
            }
        }
    } finally {
        if (channelSftp != null) channelSftp.disconnect();
        if (session != null) session.disconnect();
    }
}

   private void unzipFile(String zipFilePath, String password) throws Exception {
        try {
            net.lingala.zip4j.ZipFile zipFile = new net.lingala.zip4j.ZipFile(zipFilePath);

            if (zipFile.isEncrypted()) {
                zipFile.setPassword(password.toCharArray());
            }

            File targetDir = new File(TEMP_DIR2);
            String targetDirCanonical = targetDir.getCanonicalPath() + File.separator;

            for (net.lingala.zip4j.model.FileHeader fileHeader : zipFile.getFileHeaders()) {

                String fileName = fileHeader.getFileName();
                File outFile = new File(targetDir, fileName);

                String outFileCanonical = outFile.getCanonicalPath();

                if (!outFileCanonical.startsWith(targetDirCanonical)) {
                    throw new Exception("Blocked Zip Slip attempt: " + fileName);
                }

                if (fileHeader.isDirectory()) {
                    outFile.mkdirs();
                } else {
                    outFile.getParentFile().mkdirs();

                    zipFile.extractFile(fileHeader, targetDir.getAbsolutePath());
                }
            }

            log.info("Unzipped securely to: " + targetDir.getAbsolutePath());

        } catch (net.lingala.zip4j.exception.ZipException e) {
            throw new Exception("Failed to unzip file: " + e.getMessage(), e);
        }
    }
   
   private static void validateHashFile(String hashFilePath, String zipFilePath) throws Exception {
    
    String expectedHash = new String(Files.readAllBytes(Paths.get(hashFilePath))).trim();

    // get the hash 
    String computedHash = new SHA256().getFileChecksum(zipFilePath);

    // Compare hashes
    if (!expectedHash.equals(computedHash)) {
        throw new Exception("Hash validation failed for file: " + zipFilePath);
    }
    log.info("Hash validation successful for file: " + zipFilePath);
}
}



////  for Checksum Cal
//class SHA256sftp {
//    public String getFileChecksum(String filename) {
//        String sha256 = null;
//        try {
//            File file = new File(filename);
//            FileInputStream is = new FileInputStream(file);
//            MessageDigest digest = MessageDigest.getInstance("SHA-256");
//            byte[] byteArray = new byte[1024];
//            int bytesCount = 0;
//
//            while ((bytesCount = is.read(byteArray)) != -1) {
//                digest.update(byteArray, 0, bytesCount);
//            }
//
//            byte[] bytes = digest.digest();
//            StringBuilder sb = new StringBuilder();
//            for (byte b : bytes) {
//                sb.append(String.format("%02x", b));
//            }
//            return sb.toString();
//
//        } catch (NoSuchAlgorithmException | IOException e) {
//            log.error("Error ", e);
//        }
//
//        return sha256;
//       
//    }
//}
