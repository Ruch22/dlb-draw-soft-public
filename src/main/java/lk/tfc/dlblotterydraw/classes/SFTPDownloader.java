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
import java.nio.file.StandardCopyOption;
import java.util.zip.ZipEntry;
import java.util.zip.ZipInputStream;
import javax.crypto.spec.SecretKeySpec;


public class SFTPDownloader {

    private static final String SFTP_SERVER = "172.16.50.37";
    private static final int SFTP_PORT = 22;
    private static final String SFTP_USER = "toppan";
//    private static final String SFTP_PASSWORD = "Ab%123456";
    private static final String SFTP_PASSWORD = "ao{#PeEHRNxf0{y%";
    private static final String REMOTE_BASE_DIR = "/";
    private static final String LOCAL_LW_DIR = "C:/DLB/Data/LW/";
    private static final String LOCAL_KP_DIR = "C:/DLB/Data/KP/";
    private static final String LOCAL_AGENT_DIR = "C:/DLB/Data/";
    private static final String LOCAL_NOT_VALID = "C:/DLB/ftptest/other/";
    private static final String TEMP_DIR = "C:/DLB/ftptest/temp/";
    
    private static final String SECOND_SFTP_SERVER = "172.16.75.50";
    private static final int SECOND_SFTP_PORT = 22;
    private static final String SECOND_SFTP_USER = "toppan";
    private static final String SECOND_SFTP_PASSWORD = "T94/`klI\"8&QN(g9";
    private static final String SECOND_REMOTE_BASE_DIR = "/upload/Verification Files/Draw Files/";
    private static final String TEMP_DIR2 = "C:/DLB/ftptest/temp/pfile/";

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
    private static final Map<String, String> KP_ZIP_PASSWORD_MAP = Map.of(
        "monday", "W9x~Y0y!Z1z@A2b`",
        "tuesday", "C3d#E4f$G5g%H6h`",
        "wednesday", "I7j^K8k&L9l*iM0n",
        "thursday", "O1p(P2q)R3r-S4s`",
        "friday", "T5u=V6v`|W7w{X8x",
        "saturday", "Y9z}A0a:B1b;C2c`",
        "sunday", "D3d<E4e>F5f?G6g`"
    );
    private static final Map<String, String> LW_ZIP_PASSWORD_MAP = Map.of(
        "monday", "A1b!C2d@E3f#G4h`",
        "tuesday", "I5j$K6l%M7n&O8p`",
        "wednesday", "Q9r^S0t*U1v(W2x`",
        "thursday", "Y3z)Z4a-B5c+C6d`",
        "friday",  "E7f_D8g=H9hb|I0j",
        "saturday", "K1l{M2m}N3n:P4o`",
        "sunday" ,"Q5r<S6s>T7t;U8v`"
    );
    

    public static void main(String[] args) {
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
    }

    public static void downloadFilesFromSFTP() throws Exception {
        Session session = null;
        ChannelSftp channelSftp = null;

        try {
            // Clear all local directories before starting
            clearDirectory(TEMP_DIR);
            clearDirectory(LOCAL_LW_DIR);
            clearDirectory(LOCAL_KP_DIR);
            clearDirectory(LOCAL_AGENT_DIR);
            clearDirectory(LOCAL_NOT_VALID);

            // Create JSch object to get SFTP session
            JSch jsch = new JSch();
            session = jsch.getSession(SFTP_USER, SFTP_SERVER, SFTP_PORT);
            session.setPassword(SFTP_PASSWORD);

            java.util.Properties config = new java.util.Properties();
            config.put("StrictHostKeyChecking", "no");
            session.setConfig(config);

            // Connect to the SFTP server
            System.out.println("Connecting to SFTP server...");
            session.connect();
            System.out.println("Connected to SFTP server successfully!");

            // Open SFTP channel
            System.out.println("Opening SFTP channel...");
            channelSftp = (ChannelSftp) session.openChannel("sftp");
            channelSftp.connect();
            System.out.println("SFTP channel opened successfully!");
            
             String dateFolderName = new SimpleDateFormat("dd-MM-yyyy").format(new Date());
            //String dateFolderName = "04-03-2025";
            String remoteDir = REMOTE_BASE_DIR + dateFolderName + "/";
            System.out.println("Remote directory: " + remoteDir);

            try {
                System.out.println("Changing to remote directory: " + remoteDir);
                channelSftp.cd(remoteDir);
                System.out.println("Changed to remote directory successfully!");
            } catch (Exception e) {
                throw new Exception("Remote directory not found: " + remoteDir);
            }

            // List all files in SFTP
            System.out.println("Listing files in remote directory...");
            Vector<ChannelSftp.LsEntry> files = channelSftp.ls(".");
            if (files.isEmpty()) {
                throw new Exception("No files found in directory: " + remoteDir);
            }
            System.out.println("Files found: " + files.size());

            // Create local directories if they don't exist
            System.out.println("Creating local directories...");
            createLocalDirectories();
            System.out.println("Local directories created!");

            // Download files and validate checksums
            for (ChannelSftp.LsEntry entry : files) {
    if (!entry.getAttrs().isDir()) {
        String remoteFileName = entry.getFilename();
        
        // Skip checksum files from processing
        if (remoteFileName.endsWith("-CHECKSUM.TXT")) {
            System.out.println("Skipping checksum file: " + remoteFileName);
            continue;
        }

        System.out.println("Processing file: " + remoteFileName);
        SimpleDateFormat sdf = new SimpleDateFormat("ddMMyy");
         String formattedDate = sdf.format(new Date());
        //String formattedDate = "040325";

        // Validate file
        if (isValidFile(remoteFileName, formattedDate)) {
            System.out.println("File is valid: " + remoteFileName);

            // Download file to temporary directory
            String tempFilePath = TEMP_DIR + remoteFileName;
            System.out.println("Downloading file to temporary directory: " + tempFilePath);
            
            try (FileOutputStream outputStream = new FileOutputStream(tempFilePath)) {
                channelSftp.get(remoteFileName, outputStream);
                System.out.println("File downloaded to temporary directory: " + tempFilePath);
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
            System.out.println("Checksum file: " + checksumFileName);

            // Validate checksum
            System.out.println("Validating checksum for: " + remoteFileName);
            try (InputStream checksumInputStream = channelSftp.get(checksumFileName)) {
                String expectedChecksum = new String(checksumInputStream.readAllBytes()).trim().toLowerCase();
                SHA256sftp sha256 = new SHA256sftp();
                String computedChecksum = sha256.getFileChecksum(tempFilePath).toLowerCase();
                            System.out.println("Expected checksum: " + expectedChecksum);
                            System.out.println("Computed checksum: " + computedChecksum);

       String targetDir = getTargetDirectoryForFile(remoteFileName, formattedDate);                        
    String targetFilePath = targetDir + remoteFileName;
    String invalidFilePath = LOCAL_NOT_VALID + remoteFileName;

    if (expectedChecksum.equals(computedChecksum)) {
        Path targetPath = Paths.get(targetFilePath);
        Files.createDirectories(targetPath.getParent()); // Ensure directory exists
        Files.copy(Paths.get(tempFilePath), targetPath, StandardCopyOption.REPLACE_EXISTING);
        File tempFile = new File(tempFilePath);
        tempFile.deleteOnExit();

        System.out.println("File moved to: " + targetFilePath);
    } else {
        Path invalidPath = Paths.get(invalidFilePath);
        Files.createDirectories(invalidPath.getParent()); // Ensure directory exists
        Files.copy(Paths.get(tempFilePath), invalidPath, StandardCopyOption.REPLACE_EXISTING);
        File tempFile = new File(tempFilePath);
        tempFile.deleteOnExit();

        System.out.println("Invalid file moved to: " + invalidFilePath);
    }
    clearDirectory(TEMP_DIR);
                        } catch (Exception e) {
                            System.out.println("Error reading checksum file: " + checksumFileName);
                            JOptionPane.showMessageDialog(null, "Error reading checksum file: " + checksumFileName, "Error", JOptionPane.ERROR_MESSAGE);
                            e.printStackTrace();
                        }
                    } else {
                        System.out.println("File is invalid: " + remoteFileName);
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
                System.out.println("SFTP channel disconnected!");
            }
            if (session != null) {
                session.disconnect();
                System.out.println("SFTP session disconnected!");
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
    File dir = new File(dirPath);
    if (dir.exists()) {
        for (File file : dir.listFiles()) {
            if (!file.isDirectory()) {
                boolean deleted = false;
                int retries = 3;
                for (int i = 0; i < retries; i++) {
                    try {
                        if (file.delete()) {
                            deleted = true;
                            break;
                        } else {
                            // Force-close lingering file handles
                            System.gc();
                            Thread.sleep(100);
                        }
                    } catch (InterruptedException e) {
                        Thread.currentThread().interrupt();
                    }
                }
                if (!deleted) {
                    System.err.println("Failed to delete file: " + file.getAbsolutePath());
                }
            }
        }
    }
}

    private static void createLocalDirectories() {
        new File(LOCAL_LW_DIR).mkdirs();
        new File(LOCAL_KP_DIR).mkdirs();
        new File(LOCAL_AGENT_DIR).mkdirs();
        new File(LOCAL_NOT_VALID).mkdirs();
        new File(TEMP_DIR).mkdirs();
        new File(TEMP_DIR2).mkdirs();
    }

    private static boolean isValidFile(String fileName, String fileDate) {
        // Check agent file
        if (fileName.equals(fileDate + ".TXT")) {
            System.out.println("Agent file detected: " + fileName);
            return true;
        }

        // Validate LW/KP files
        //String dayOfWeek = "tuesday"; // Hardcoded for testing
           String dayOfWeek=new SimpleDateFormat("EEEE").format(new Date()).toLowerCase();
        String filePrefix = fileName.substring(0, 1);
        String expectedPrefix = getPrefixForDay(dayOfWeek, filePrefix);
        System.out.println("Expected prefix: " + expectedPrefix);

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

    private static String getTargetDirectoryForFile(String fileName, String drawNumber) {
        if (fileName.startsWith("L")) {
            return LOCAL_LW_DIR;
        } else if (fileName.startsWith("K")) {
            return LOCAL_KP_DIR;
        } else if (fileName.equals(drawNumber + ".TXT")) {
            return LOCAL_AGENT_DIR; // Agent file
        } else {
            return LOCAL_NOT_VALID; // Invalid file
        }
    }
    
    //printer file ftp
    public static void downloadAndUnzipSecondSFTP() throws Exception {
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

        System.out.println("Connecting to SFTP server...");
        session.connect();
        channelSftp = (ChannelSftp) session.openChannel("sftp");
        channelSftp.connect();
        System.out.println("Connected to SFTP server successfully!");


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
System.out.println("Navigating to: " + remoteDir);

            try {
                 channelSftp.cd("/"); //root
                // Attempt to change  remote directory
                channelSftp.cd(remoteDir);
                System.out.println("Successfully changed to directory: " + remoteDir);

                // List all files 
                System.out.println("Listing files in directory: " + remoteDir);
                Vector<ChannelSftp.LsEntry> files = channelSftp.ls(".");
                boolean fileProcessed = false; // Flag to track if a file has been processed

                for (ChannelSftp.LsEntry entry : files) {
                    String fileName = entry.getFilename();
                    System.out.println("Found file: " + fileName);

                    // Check current date and is a zip file
                    if (fileName.contains(currentDate) && fileName.endsWith(".zip")) {
                        System.out.println("Found matching zip file: " + fileName);
                           
                         clearDirectory(TEMP_DIR2);
                        // Download the zip file
                        String tempZipFilePath = TEMP_DIR2 + fileName;
                        try (FileOutputStream outputStream = new FileOutputStream(tempZipFilePath)) {
                            channelSftp.get(fileName, outputStream);
                            System.out.println("Downloaded zip file to: " + tempZipFilePath);
                        }

                        // Download the corresponding HASHCODE_ TXT file
                        String hashFileName = "HASHCODE_" + fileName.replace(".zip", ".txt");
                        String tempHashFilePath = TEMP_DIR2 + hashFileName;
                        try (FileOutputStream hashOutputStream = new FileOutputStream(tempHashFilePath)) {
                            channelSftp.get(hashFileName, hashOutputStream);
                            System.out.println("Downloaded hash file to: " + tempHashFilePath);
                        }

                        // Get password for the current day and folder type
                        String password = passwordMap.get(dayOfWeek);
                        System.out.println("Password: " + password);

                        if (password == null) {
                            throw new Exception("No password found for day: " + dayOfWeek);
                        }
                         
                        

                        // Validate the hash file
                        validateHashFile(tempHashFilePath, tempZipFilePath);
                        System.out.println("Hash validation successful for file: " + tempZipFilePath);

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
System.out.println("Unzipped successfully: " + tempZipFilePath);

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
                    System.out.println("Unzipped file copied to: " + targetPath);
                } catch (IOException e) {
                    System.out.println("Error copying file: " + unzippedFile.getName());
                    e.printStackTrace();
                }
            } else {
                System.out.println("Skipped file: " + unzippedFile.getName());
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
                    System.out.println("Skipping to the next folder...");
                    continue;
                }
            } catch (Exception e) {
                System.out.println("Directory not found or inaccessible: " + remoteDir);
                System.out.println("Error: " + e.getMessage());
                continue; // Skip to the next folder
            }
        }
    } finally {
        if (channelSftp != null) channelSftp.disconnect();
        if (session != null) session.disconnect();
    }
}
    //Helper methods  printer file copy
   private static void unzipFile(String zipFilePath, String password) throws Exception {
    try {
        net.lingala.zip4j.ZipFile zipFile = new net.lingala.zip4j.ZipFile(zipFilePath);
        if (zipFile.isEncrypted()) {
            zipFile.setPassword(password.toCharArray());
        }
        zipFile.extractAll(TEMP_DIR2);
        System.out.println("Unzipped file to: " + TEMP_DIR2);
    } catch (net.lingala.zip4j.exception.ZipException e) {
        throw new Exception("Failed to unzip file: " + e.getMessage());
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
    System.out.println("Hash validation successful for file: " + zipFilePath);
}
}



//  for Checksum Cal
class SHA256sftp {
    public String getFileChecksum(String filename) {
        String sha256 = null;
        try {
            File file = new File(filename);
            FileInputStream is = new FileInputStream(file);
            MessageDigest digest = MessageDigest.getInstance("SHA-256");
            byte[] byteArray = new byte[1024];
            int bytesCount = 0;

            while ((bytesCount = is.read(byteArray)) != -1) {
                digest.update(byteArray, 0, bytesCount);
            }

            byte[] bytes = digest.digest();
            StringBuilder sb = new StringBuilder();
            for (byte b : bytes) {
                sb.append(String.format("%02x", b));
            }
            return sb.toString();

        } catch (NoSuchAlgorithmException | IOException e) {
            e.printStackTrace();
        }

        return sha256;
       
    }
}
